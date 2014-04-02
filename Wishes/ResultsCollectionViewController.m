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
	
	navigationTitle = self.navigationItem.title;
	self.navigationItem.title = @"Loading ...";
	
	//TODO: simplify this
	
	if ([self.category isEqualToString:@"Listen"])
	{
		//TODO: use specific term attributes if search shows no results
		searchTerm = [NSString stringWithFormat:@"%@ %@ %@ %@", self.searchInfos[@"main"], self.searchInfos[@"artist"], self.searchInfos[@"album"], self.searchInfos[@"track"]];
		searchString = [NSString stringWithFormat:iTunesSearchString, [[NSUserDefaults standardUserDefaults] stringForKey:@"itunes_store_country"], searchTerm, self.searchInfos[@"mediaID"], @"album", maxResultsToLoad ];
		
		[self loadSearchResultsWithString:searchString fromSource:@"iTunes"];
	}
	else if ([self.category isEqualToString:@"Watch"])
	{
		searchTerm = [NSString stringWithFormat:@"%@ %@ %@ %@ %@", self.searchInfos[@"main"], self.searchInfos[@"title"], self.searchInfos[@"director"], self.searchInfos[@"producer"], self.searchInfos[@"actor"]];
		searchString = [NSString stringWithFormat:iTunesSearchString, [[NSUserDefaults standardUserDefaults] stringForKey:@"itunes_store_country"], searchTerm, self.searchInfos[@"mediaID"], @"movie", maxResultsToLoad ];
		
		[self loadSearchResultsWithString:searchString fromSource:@"iTunes"];
	}
	else if ([self.category isEqualToString:@"Read"])
	{
		searchTerm = [NSString stringWithFormat:@"%@ %@ %@", self.searchInfos[@"main"], self.searchInfos[@"author"], self.searchInfos[@"title"]];
		searchString = [NSString stringWithFormat:iTunesSearchString, [[NSUserDefaults standardUserDefaults] stringForKey:@"itunes_store_country"], searchTerm, self.searchInfos[@"mediaID"], @"ebook", maxResultsToLoad ];
		
		[self loadSearchResultsWithString:searchString fromSource:@"iTunes"];
	}
	else if ([self.category isEqualToString:@"Purchase"] || [self.category isEqualToString:@"Eat"] || [self.category isEqualToString:@"Travel"])
	{
		searchString = [NSString stringWithFormat:wikimediaSearchString, @"en", self.searchInfos[@"main"]];
		//TODO: replace with designated wikipedia country in userDefaults
		
		[self loadSearchResultsWithString:searchString fromSource:@"Wikimedia"];
	}
}

- (void)loadSearchResultsWithString:(NSString *)searchString fromSource:(NSString *)source
{
	// Build search string
	NSURL *searchURL = [NSURL URLWithString:[searchString stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding]];
	
	// Load JSON data from API
	NSData *searchData = [NSData dataWithContentsOfURL:searchURL];
	
	NSError *error;
	NSDictionary *jsonData, *imgJsonData;
	
	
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
					}
				}];
			}
		}
		else {
			self.navigationItem.title = @"No Results";
		}
		
	}
	else if ([source isEqualToString:@"Wikimedia"]) {
		
		// Parse received JSON data
		if (searchData != nil && (jsonData = [NSJSONSerialization JSONObjectWithData:searchData options:NSJSONReadingMutableLeaves error:&error]) &&
			jsonData[@"query"][@"pages"]) {
			
			NSArray *allKeys = [jsonData[@"query"][@"pages"] allKeys];
			
			for (int i = 0; i < [jsonData[@"query"][@"pages"] count] && i < maxResultsToLoad; i++)
			{
				NSString *imgTitle = jsonData[@"query"][@"pages"][allKeys[i]][@"title"];
				NSURL *imgQueryURL = [NSURL URLWithString:[[NSString stringWithFormat:wikimediaImageQueryString, @"en", imgTitle] stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding]];
								 //TODO: replace with designated wikipedia country in userDefaults
				
				NSLog(@"imgQueryURL #%d: %@", i, imgQueryURL);
				
				NSData *imgQueryData = [NSData dataWithContentsOfURL:imgQueryURL];
				
				if (imgQueryData != nil && (imgJsonData = [NSJSONSerialization JSONObjectWithData:imgQueryData options:NSJSONReadingMutableLeaves error:&error]) &&
					imgJsonData[@"query"][@"pages"]) {
					
					NSURL *imgURL = [NSURL URLWithString:imgJsonData[@"query"][@"pages"][@"-1"][@"imageinfo"][0][@"url"]];
					NSLog(@"imgURL #%d: %@", i, imgURL);
					
					// Download the image asynchronously
					[WishesHandler downloadImageWithURL:imgURL completionBlock:^(BOOL succeeded, UIImage *img) {
						if (succeeded) {
							if (img){
								[self.wikimediaImages addObject:[WishesHandler resizeImage:img toWidth:400]];
								// TODO: input resizedimages
								
								[self.collectionView reloadData];
								self.navigationItem.title = navigationTitle;
							}
						}
					}];
					
				}
			}
			
		}
		else {
			self.navigationItem.title = @"No Results";
		}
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
			
			// Resize and reposition imageView frame according to actual downloaded image's size
			CGRect imageFrame = cell.imageView.frame;
			imageFrame.size.height = cell.imageView.frame.size.width * (resultImage.size.height / resultImage.size.width);
			imageFrame.origin.y += (cell.imageView.frame.size.height - imageFrame.size.height) / 2.0;
			cell.imageView.frame = imageFrame;
		}
	}
	else if ([self.wikimediaImages count] > 0)
	{
		if ((resultImage = self.wikimediaImages[indexPath.row])) {
			cell.imageView.image = resultImage;
			
			// Resize and reposition imageView frame according to actual downloaded image's size
			CGRect imageFrame = cell.imageView.frame;
			imageFrame.size.height = cell.imageView.frame.size.width * (resultImage.size.height / resultImage.size.width);
			imageFrame.origin.y += (cell.imageView.frame.size.height - imageFrame.size.height) / 2.0;
			cell.imageView.frame = imageFrame;
		}
	}

	return cell;
}


#pragma mark - Return infos

- (void)returnSelectedResult:(UITapGestureRecognizer *)gestureRecognizer
{
	NSIndexPath *indexPath = [self.collectionView indexPathForItemAtPoint:[gestureRecognizer locationInView:self.collectionView]];
	
	AddWishViewController *addWishViewController = (AddWishViewController *)[self.navigationController viewControllers][1];
	
	if ([self.iTunesResults count] > 0) {
		[addWishViewController setSelectedResult:self.iTunesResults[indexPath.row]];
	} else if ([self.wikimediaImages count] > 0) {
		[addWishViewController setSelectedResultImage:self.wikimediaImages[indexPath.row]];
	}
	
	
	
	[self.navigationController popToViewController:addWishViewController animated:YES];
}


@end
