//
//  AddListenWishViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 23.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AddListenWishViewController.h"

@interface AddListenWishViewController ()

@end

@implementation AddListenWishViewController


#pragma mark - View functions

- (void)viewDidLoad
{
    [super viewDidLoad];

	self.category = @"Listen";
	self.iTunesMediaIdentifier = @"music";
	allowImageEditing = YES;
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}


#pragma mark - Editing of already stored with

- (void)loadWishToEdit
{
	[super loadWishToEdit];
	
	self.wish = (ListenWish *)self.wishToEdit;
	
	self.artistField.text = self.wish.artist;
	self.albumField.text = self.wish.album;
	self.trackField.text = self.wish.title;
}


#pragma mark - Editing

- (IBAction)labelEditChanged:(id)sender
{
	if (!detailsShown)
	{
		self.label = self.mainField.text;
	}
	else
	{
		NSArray *fields = @[self.artistField.text, self.albumField.text, self.trackField.text];
		NSString *seperatorOne, *seperatorTwo;
		seperatorOne = seperatorTwo = @"";
		if (![fields[0] isEqualToString:@""] && (![fields[1] isEqualToString:@""] || ![fields[2] isEqualToString:@""])) {
			seperatorOne = @" - ";
		}
		if (![fields[1] isEqualToString:@""] && ![fields[2] isEqualToString:@""]) {
			seperatorTwo = @" - ";
		}
		
		self.label = [NSString stringWithFormat:@"%@%@%@%@%@", self.artistField.text, seperatorOne, self.albumField.text, seperatorTwo, self.trackField.text];
	}
}

- (IBAction)labelEditEnded:(id)sender
{
	if ( ![self.artistField.text isEqualToString:@""] &&
		 (![self.albumField.text isEqualToString:@""] || ![self.trackField.text isEqualToString:@""]) )
	{
		// [self setInfoFromiTunesAPI];
	}
}

- (IBAction)starPressed:(id)sender
{
	[super starPressed:sender];
}

- (IBAction)showDetails:(id)sender
{
	[super showDetails];
}


#pragma mark - API Search

- (NSDictionary *)collectSearchInfos
{
	return @{
			 @"main"		: self.mainField.text,
			 @"artist"		: self.artistField.text,
			 @"album"		: self.albumField.text,
			 @"track"		: self.trackField.text,
			 @"year"		: self.yearField.text,
			 @"mediaID"		: self.iTunesMediaIdentifier // TODO: move mediaID to super-class
			 };
}

- (void)fillFieldsWithSelectedResultData
{
	[super fillFieldsWithSelectedResultData];
	
	[self.artistField setText:self.iTunesResult[@"artistName"]];
	[self.albumField setText:self.iTunesResult[@"collectionName"]];
}


#pragma mark - Saving Wish

- (IBAction)saveWish:(id)sender
{
	[super saveWish:sender];
	
	self.wish.artist = self.artistField.text;
	self.wish.album = self.albumField.text;
	self.wish.title = self.trackField.text;
	
	
	[WishesHandler saveWish:self.wish andDismissViewController:self];
}

- (IBAction)cancel:(id)sender
{
	[super cancel:sender];
}


#pragma mark - Image Picker

- (IBAction)requestImagePicker:(id)sender
{
	[super requestImagePicker:sender];
}


#pragma mark - Get Pasteboard Content

- (IBAction)pastePasteboardContent:(id)sender
{
	[super pastePasteboardContent:sender];
}


@end
