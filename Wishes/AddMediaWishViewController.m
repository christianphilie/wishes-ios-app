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
}


#pragma mark - Editing of already stored with

- (void)loadWishToEdit
{
	[super loadWishToEdit];
	
	self.wish = (MediaWish *)self.wishToEdit;
	
	self.yearField.text = [NSString stringWithFormat:@"%@", self.wish.year];
	self.genreField.text = self.wish.genre;
	
	if (![self.wish.quote isEqualToString:@""])
		self.quoteLabel.text = self.wish.quote;
}


#pragma mark - API Search

- (void)fillFieldsWithSelectedResultData
{
	[super fillFieldsWithSelectedResultData];
	
	self.iTunesResult = [NSMutableDictionary dictionaryWithDictionary:self.selectedResult];

	NSURL *artworkURL = [WishesHandler iTunesArtworkURLFromLocation:self.iTunesResult[@"artworkUrl100"] withSize:600];
	
	// Download the image asynchronously
	[WishesHandler downloadImageWithURL:artworkURL completionBlock:^(BOOL succeeded, UIImage *artworkImg) {
		if (succeeded) [self insertImage:artworkImg animated:YES];
	}];
	
	[self.genreField setText:self.iTunesResult[@"primaryGenreName"]];
	
	NSString *releaseYear = [(NSString *)self.iTunesResult[@"releaseDate"] substringToIndex:4];
	[self.yearField setText:releaseYear];
}

#pragma mark - Saving Wish

- (void)savePressed:(id)sender
{
	[super savePressed:sender];
}

- (void)prepareWishForSave
{
	[super prepareWishForSave];
	
	self.wish.iTunesResult = self.iTunesResult;
	self.wish.link = self.iTunesResult[@"collectionViewUrl"]; //TODO: use affiliate link
	
	if (![self.yearField.text isEqualToString:@""])
		self.wish.year = [NSNumber numberWithInteger:[self.yearField.text integerValue]];
	self.wish.genre = self.genreField.text;
	self.wish.quote = [self.quoteLabel.text isEqualToString:@"Quote"] ? @"" : self.quoteLabel.text;
}


@end
