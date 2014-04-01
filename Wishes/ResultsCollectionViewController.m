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
	
	//TODO: simplify this
	
	if ([self.category isEqualToString:@"Listen"])
	{
		//TODO: use specific term attributes if search shows no results
		searchTerm = [NSString stringWithFormat:@"%@ %@ %@ %@", self.searchInfos[@"main"], self.searchInfos[@"artist"], self.searchInfos[@"album"], self.searchInfos[@"track"]];
		searchString = [NSString stringWithFormat:@"https://itunes.apple.com/search?country=%@&term=%@&media=%@&entity=%@&limit=%d", [[NSUserDefaults standardUserDefaults] stringForKey:@"itunes_store_country"], searchTerm, self.searchInfos[@"mediaID"], @"album", maxResultsToLoad ];
		
		[self loadSearchResultsWithString:searchString fromSource:@"iTunes"];
	}
	else if ([self.category isEqualToString:@"Watch"])
	{
		searchTerm = [NSString stringWithFormat:@"%@ %@ %@ %@ %@", self.searchInfos[@"main"], self.searchInfos[@"title"], self.searchInfos[@"director"], self.searchInfos[@"producer"], self.searchInfos[@"actor"]];
		searchString = [NSString stringWithFormat:@"https://itunes.apple.com/search?country=%@&term=%@&media=%@&entity=%@&limit=%d", [[NSUserDefaults standardUserDefaults] stringForKey:@"itunes_store_country"], searchTerm, self.searchInfos[@"mediaID"], @"movie", maxResultsToLoad ];
		
		[self loadSearchResultsWithString:searchString fromSource:@"iTunes"];
	}
	else if ([self.category isEqualToString:@"Read"])
	{
		searchTerm = [NSString stringWithFormat:@"%@ %@ %@", self.searchInfos[@"main"], self.searchInfos[@"author"], self.searchInfos[@"title"]];
		searchString = [NSString stringWithFormat:@"https://itunes.apple.com/search?country=%@&term=%@&media=%@&entity=%@&limit=%d", [[NSUserDefaults standardUserDefaults] stringForKey:@"itunes_store_country"], searchTerm, self.searchInfos[@"mediaID"], @"ebook", maxResultsToLoad ];
		
		[self loadSearchResultsWithString:searchString fromSource:@"iTunes"];
	}
}

- (void)loadSearchResultsWithString:(NSString *)searchString fromSource:(NSString *)source
{
	//TODO: use enum instead of strings
	if ([source isEqualToString:@"iTunes"]) {
	
		// Build search string
		NSURL *searchURL = [NSURL URLWithString:[searchString stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding]];

		// Load JSON data from iTunes API
		NSData *searchData = [NSData dataWithContentsOfURL:searchURL];

		// Parse received JSON data
		NSError *error;
		NSDictionary *jsonData;
		if ((jsonData = [NSJSONSerialization JSONObjectWithData:searchData options:NSJSONReadingMutableLeaves error:&error]) &&
			[jsonData[@"resultCount"] intValue] > 0) {
			
			for (int i = 0; i < [jsonData[@"resultCount"] intValue] && i < maxResultsToLoad; i++)
			{
				self.iTunesResults[i] = [NSMutableDictionary dictionaryWithDictionary:jsonData[@"results"][i]];
				
				NSMutableString *artworkLocation = [NSMutableString stringWithString:self.iTunesResults[i][@"artworkUrl100"]];
				[artworkLocation replaceOccurrencesOfString:@"100x100" withString:@"200x200" options:NSLiteralSearch range:NSMakeRange(0, [artworkLocation length])];
				NSURL *artworkURL = [NSURL URLWithString:artworkLocation];
				
				
				// Download the image asynchronously
				[self downloadImageWithURL:artworkURL completionBlock:^(BOOL succeeded, UIImage *artworkImg) {
					if (succeeded) {
						[(NSMutableDictionary *)(self.iTunesResults[i]) setObject:artworkImg forKey:@"artworkImg"];
						
						[self.collectionView reloadData];
						self.navigationItem.title = navigationTitle;
					}
				}];
			}
		}
	}
	else if ([source isEqualToString:@"Wikimedia"]) {
		//TODO: implement Wikimedia search
	}
}

#pragma mark - Collection View data source

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView
{
	// Return the number of sections.
	return 1; //TODO: set depending on number of result sources
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section
{
	// Return the number of rows in the section.
	return [self.iTunesResults count]; //TODO: set depending on source
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath
{
	ResultCollectionViewCell *cell = (ResultCollectionViewCell *)[self.collectionView dequeueReusableCellWithReuseIdentifier:@"ResultCollectionViewCell" forIndexPath:indexPath];
	
	if (self.iTunesResults[indexPath.row][@"artworkImg"]){
		UIImage *resultImage = self.iTunesResults[indexPath.row][@"artworkImg"];
		cell.imageView.image = resultImage;
		
		// Resize and reposition imageView frame according to actual downloaded image's size
		CGRect imageFrame = cell.imageView.frame;
		imageFrame.size.height = cell.imageView.frame.size.width * (resultImage.size.height / resultImage.size.width);
		imageFrame.origin.y += (cell.imageView.frame.size.height - imageFrame.size.height) / 2.0;
		cell.imageView.frame = imageFrame;
	}

	return cell;
}


#pragma mark - Return infos

- (void)returnSelectedResult:(UITapGestureRecognizer *)gestureRecognizer
{
	NSIndexPath *indexPath = [self.collectionView indexPathForItemAtPoint:[gestureRecognizer locationInView:self.collectionView]];
	
	AddWishViewController *addWishViewController = (AddWishViewController *)[self.navigationController viewControllers][1];
	[addWishViewController setSelectedResult:self.iTunesResults[indexPath.row]];
	
	[self.navigationController popToViewController:addWishViewController animated:YES];
}


#pragma mark - Helper functions

//TODO: put these into WishesHandler

- (void)downloadImageWithURL:(NSURL *)url completionBlock:(void (^)(BOOL succeeded, UIImage *image))completionBlock
{
    NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:url];
	[NSURLConnection sendAsynchronousRequest:request queue:[NSOperationQueue mainQueue] completionHandler:^(NSURLResponse *response, NSData *data, NSError *error) {
		if ( !error ) {
			UIImage *image = [[UIImage alloc] initWithData:data];
			completionBlock(YES,image);
		} else {
			completionBlock(NO,nil);
		}
	}];
}

- (UIImage *)resizeImage:(UIImage *)imageToResize
{
	imgHeight = ((imgWidth / imageToResize.size.width) * imageToResize.size.height);
	CGSize newSize = CGSizeMake(imgWidth *2, imgHeight *2);
	CGRect newRectangle = CGRectMake(0, 0, imgWidth *2, imgHeight *2);
	
	UIGraphicsBeginImageContext(newSize);
	[imageToResize drawInRect:newRectangle];
	UIImage *resizedImage = UIGraphicsGetImageFromCurrentImageContext();
	UIGraphicsEndImageContext();
	
	return resizedImage;
}

@end
