//
//  ResultsCollectionViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 21.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "ResultsCollectionViewController.h"

#import "ResultCollectionViewCell.h"
#import "AddWishViewController.h"

@interface ResultsCollectionViewController ()

@end

@implementation ResultsCollectionViewController

int maxResultsToLoad;
NSString *navigationTitle;

- (void)viewDidLoad
{
    [super viewDidLoad];
    // Do any additional setup after loading the view.
	
	self.iTunesResults = [NSMutableArray array];
	self.wikimediaImages = [NSMutableArray array];
	
	navigationTitle = self.navigationItem.title;
	self.navigationItem.title = @"Loading ...";
	
	// Options
	maxResultsToLoad = 24;
}

- (void)viewDidAppear:(BOOL)animated
{
	[super viewDidAppear:animated];
	
	[self startAPISearches];
	
	UITapGestureRecognizer *tapGestureRecognizer = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(returnSelectedResult:)];
    tapGestureRecognizer.numberOfTapsRequired = 1;
    [self.collectionView addGestureRecognizer:tapGestureRecognizer];
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}


#pragma mark - Search APIs

- (void)startAPISearches
{
	NSString *searchTerm, *searchString;
	
	//TODO: use enum instead
	if ([self.category isEqualToString:@"Listen"])
	{
		searchTerm = [NSString stringWithFormat:@"%@", self.searchQuery];
		searchString = [NSString stringWithFormat:iTunesSearchString, [[NSUserDefaults standardUserDefaults] stringForKey:@"itunes_store_country"], searchTerm, @"music", @"album", maxResultsToLoad ];
		
		[self loadSearchResultsWithString:searchString fromSource:@"iTunes"];
	}
	else if ([self.category isEqualToString:@"Watch"])
	{
		searchTerm = [NSString stringWithFormat:@"%@", self.searchQuery];
		searchString = [NSString stringWithFormat:iTunesSearchString, [[NSUserDefaults standardUserDefaults] stringForKey:@"itunes_store_country"], searchTerm, @"movie", @"movie", maxResultsToLoad ];
		
		[self loadSearchResultsWithString:searchString fromSource:@"iTunes"];
	}
	else if ([self.category isEqualToString:@"Read"])
	{
		searchTerm = [NSString stringWithFormat:@"%@", self.searchQuery];
		searchString = [NSString stringWithFormat:iTunesSearchString, [[NSUserDefaults standardUserDefaults] stringForKey:@"itunes_store_country"], searchTerm, @"ebook", @"ebook", maxResultsToLoad ];
		
		[self loadSearchResultsWithString:searchString fromSource:@"iTunes"];
	}
	else 
	{
		searchString = [NSString stringWithFormat:wikimediaSearchString, [[NSUserDefaults standardUserDefaults] stringForKey:@"wikimedia_language"], self.searchQuery];
		
		[self loadSearchResultsWithString:searchString fromSource:@"Wikimedia"];
	}
}

- (void)loadSearchResultsWithString:(NSString *)searchString fromSource:(NSString *)source
{
	// Build search string
	NSURL *searchURL = [NSURL URLWithString:[searchString stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding]];
	NSLog(@"searchString: %@", [searchString stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding]);
	
	// Load JSON data from API
	NSData *searchData = [NSData dataWithContentsOfURL:searchURL];
	
	NSError *error;
	NSDictionary *jsonData, *imgJsonData;
	
	if (searchData) {
		if ([source isEqualToString:@"iTunes"]) { //TODO: use enum instead of strings

			// Parse received JSON data
			if ((jsonData = [NSJSONSerialization JSONObjectWithData:searchData options:NSJSONReadingMutableLeaves error:&error]) &&
				[jsonData[@"resultCount"] intValue] > 0) {
				
				for (int i = 0; i < [jsonData[@"resultCount"] intValue] && i < maxResultsToLoad; i++)
				{
					self.iTunesResults[i] = [NSMutableDictionary dictionaryWithDictionary:jsonData[@"results"][i]];
									
					NSURL *artworkURL = [WishesHandler iTunesArtworkURLFromLocation:self.iTunesResults[i][@"artworkUrl100"] withSize:200];
					
					// Download the image asynchronously
					[WishesHandler downloadImageWithURL:artworkURL completionBlock:^(BOOL succeeded, UIImage *artworkImg) {
						if (succeeded) {
							[(NSMutableDictionary *)(self.iTunesResults[i]) setObject:artworkImg forKey:@"artworkImg"];
							
							[self.collectionView reloadData];
							
							self.navigationItem.title = navigationTitle;
							[self.activityIndicator stopAnimating];
						}
					}];
				}
			}
			else {
				self.navigationItem.title = @"No Results";
				[self.activityIndicator stopAnimating];
			}
			
		}
		else if ([source isEqualToString:@"Wikimedia"]) {
			
			// Parse received JSON data
			if (searchData != nil && (jsonData = [NSJSONSerialization JSONObjectWithData:searchData options:NSJSONReadingMutableLeaves error:&error]) && [jsonData isKindOfClass:[NSDictionary class]] && jsonData[@"query"][@"pages"]) {
				
				NSArray *allKeys = [jsonData[@"query"][@"pages"] allKeys];
				
				for (int i = 0; i < [jsonData[@"query"][@"pages"] count] && i < maxResultsToLoad; i++)
				{
					NSString *imgTitle = jsonData[@"query"][@"pages"][allKeys[i]][@"title"];
					NSURL *imgQueryURL = [NSURL URLWithString:[[NSString stringWithFormat:wikimediaImageQueryString, @"en", imgTitle] stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding]];
									 //TODO: replace with designated wikipedia country in userDefaults
					
					NSData *imgQueryData = [NSData dataWithContentsOfURL:imgQueryURL];
					
					if (imgQueryData != nil && (imgJsonData = [NSJSONSerialization JSONObjectWithData:imgQueryData options:NSJSONReadingMutableLeaves error:&error]) &&
						imgJsonData[@"query"][@"pages"]) {
						
						NSURL *imgURL = [NSURL URLWithString:imgJsonData[@"query"][@"pages"][@"-1"][@"imageinfo"][0][@"url"]];
						
						// Download the image asynchronously
						[WishesHandler downloadImageWithURL:imgURL completionBlock:^(BOOL succeeded, UIImage *img) {
							if (succeeded) {
								if (img){
									[self.wikimediaImages addObject:[WishesHandler resizeImage:img toWidth:400]];
									
									[self.collectionView reloadData];
									
									self.navigationItem.title = navigationTitle;
									[self.activityIndicator stopAnimating];
								}
							}
						}];
						
					}
				}
				
			}
			else {
				self.navigationItem.title = @"No Results";
				[self.activityIndicator stopAnimating];
			}
		}
	}
	else {
		UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Oh!" message:@"You need to have a data connection to search for images!" delegate:nil cancelButtonTitle:@"Ok" otherButtonTitles:nil];
		[alert show];
		
		AddWishViewController *addWishViewController = (AddWishViewController *)[self.navigationController viewControllers][1];
		[self.navigationController popToViewController:addWishViewController animated:YES];
	}
}

#pragma mark - Collection View data source

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView
{
	// Return the number of sections.
	return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section
{
	// Return the number of rows in the section.
	if ([self.iTunesResults count] > 0)
		return [self.iTunesResults count];
	else if ([self.wikimediaImages count] > 0)
		return [self.wikimediaImages count];
	
	return 0;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath
{
	ResultCollectionViewCell *cell = (ResultCollectionViewCell *)[self.collectionView dequeueReusableCellWithReuseIdentifier:@"ResultCollectionViewCell" forIndexPath:indexPath];
	
	UIImage *resultImage;
	
	if ([self.iTunesResults count] > 0)
	{
		if ((resultImage = self.iTunesResults[indexPath.row][@"artworkImg"])){
			cell.imageView.image = resultImage;
		}
	}
	else if ([self.wikimediaImages count] > 0)
	{
		if ((resultImage = self.wikimediaImages[indexPath.row])) {
			cell.imageView.image = resultImage;
		}
	}

	return cell;
}


#pragma mark - Return infos

- (void)returnSelectedResult:(UITapGestureRecognizer *)gestureRecognizer
{
	NSIndexPath *indexPath = [self.collectionView indexPathForItemAtPoint:[gestureRecognizer locationInView:self.collectionView]];
	
	AddWishViewController *addWishViewController = (AddWishViewController *)self.navigationController.viewControllers[[self.navigationController.viewControllers count] - 2];
	
	if ([self.iTunesResults count] > 0) {
		[addWishViewController setSelectedResult:self.iTunesResults[indexPath.row]];
	} else if ([self.wikimediaImages count] > 0) {
		[addWishViewController setSelectedResultImage:self.wikimediaImages[indexPath.row]];
	}
	
	
	
	[self.navigationController popToViewController:addWishViewController animated:YES];
}


@end
