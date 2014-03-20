//
//  AddMediaWishViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 19.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AddMediaWishViewController.h"


#import <MobileCoreServices/UTCoreTypes.h>

@interface AddMediaWishViewController () 

@end

@implementation AddMediaWishViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
	
	[[NSUserDefaults standardUserDefaults] synchronize];
	self.iTunesStoreCountry = [[NSUserDefaults standardUserDefaults] stringForKey:@"itunes_store_country"];
	if (!self.iTunesStoreCountry) {
		[[NSUserDefaults standardUserDefaults] setValue:@"DE" forKey:@"itunes_store_country"];
		self.iTunesStoreCountry = @"DE"; //TODO: change this default assignment
	}
	
	self.quoteView.delegate = self;
}


#pragma mark - Editing

- (void)textViewDidBeginEditing:(UITextView *)textView
{
    if ([textView.text isEqualToString:@"Quote"]) {
		placeholderColor = textView.textColor;
		textView.text = @"";
		textView.textColor = wishesHandler.categories[self.category][@"color"];; //optional
    }
    [textView becomeFirstResponder];
}

- (void)textViewDidEndEditing:(UITextView *)textView
{
    if ([textView.text isEqualToString:@""]) {
        textView.text = @"Quote";
        textView.textColor = placeholderColor;
    }
    [textView resignFirstResponder];
}


#pragma mark - Saving Wish

- (void)saveWish:(id)sender withAdditionalAssignments:(void (^)(void))assignmentsBlock
{
	if ([self.label isEqualToString:@""] && !saveWithoutLabel) {
		UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Oops!" message:@"Are you sure you want to create the wish without a title?" delegate:self cancelButtonTitle:@"Cancel" otherButtonTitles:@"Create", nil];
		[alert show];
		return;
	}
	
	NSManagedObjectContext *context = [appDelegate managedObjectContext];
	//TODO: instead use wishesHandler everywhere
	
	// Create a new managed object of type ListenWish
	self.wish = [NSEntityDescription insertNewObjectForEntityForName:wishesHandler.categories[self.category][@"entity"] inManagedObjectContext:context];
	
	self.wish.genre = self.genreField.text;
	self.wish.image = UIImageJPEGRepresentation(self.image, JPEGRepresentationQuality);
	self.wish.iTunesResult = self.iTunesResult;
	self.wish.label = self.label;
	self.wish.link = self.iTunesResult[@"collectionViewUrl"]; //TODO: use affiliate link
	self.wish.quote = [self.quoteView.text isEqualToString:@"Quote"] ? @"" : self.quoteView.text;
	self.wish.rating = self.rating;
	self.wish.recommendedBy = self.recommendedField.text;
	self.wish.year = [NSNumber numberWithInteger:[self.yearField.text integerValue]];
	
	
	assignmentsBlock();
	
	
	NSError *error = nil;
	if ( ![self.wish.managedObjectContext save:&error] ) {
		//TODO: Replace this implementation with code to handle the error appropriately.
		// abort() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
		NSLog(@"Could not save to data store %@, %@", [error localizedDescription], [error userInfo]);
		abort();
	}
	[appDelegate saveContext];
	NSLog(@"saved wish: %@", self.wish);
	
	[[self presentingViewController] dismissViewControllerAnimated:YES completion:nil];
}


#pragma mark - API Search

- (void)fetchArtworkAndInfoFromiTunesAPI
{
	// Build search string
	NSMutableString *searchString = [NSMutableString stringWithFormat:@"https://itunes.apple.com/search?country=%@&term=%@&media=%@&limit=%d", self.iTunesStoreCountry, self.label, self.iTunesMediaIdentifier, 4];
	NSURL *searchURL = [NSURL URLWithString:[searchString stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding]];
	
	// Load JSON data from iTunes API
	NSData *searchData = [NSData dataWithContentsOfURL:searchURL];
	
	// Parse received JSON data
	NSError *error;
	NSDictionary *jsonObject;
	if ((jsonObject = [NSJSONSerialization JSONObjectWithData:searchData options:NSJSONReadingMutableLeaves error:&error]) &&
		[jsonObject[@"resultCount"] intValue] > 0) {
		
		
		self.iTunesResult = jsonObject[@"results"][0];
		
		// Load hi-res artwork from iTunes
		NSMutableString *artworkLocation = [NSMutableString stringWithString:self.iTunesResult[@"artworkUrl100"]];
		[artworkLocation replaceOccurrencesOfString:@"100x100"
										 withString:@"600x600"
											options:NSLiteralSearch
											  range:NSMakeRange(0, [artworkLocation length])];
		
		NSURL *artworkURL = [NSURL URLWithString:artworkLocation];
		
		// Download the image asynchronously
        [self downloadImageWithURL:artworkURL completionBlock:^(BOOL succeeded, UIImage *artworkImg) {
			if (succeeded) {
				// Insert artwork as image
				[self insertImage:artworkImg];
            }
        }];
		
		
		// Set genre from iTunes
		self.genreField.text = self.iTunesResult[@"primaryGenreName"];
	}
}


@end
