//
//  AddWatchWishViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 04.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AddWatchWishViewController.h"

@interface AddWatchWishViewController ()

@end

@implementation AddWatchWishViewController


#pragma mark - View functions

- (void)viewDidLoad
{
    [super viewDidLoad];
    
    self.category = @"Watch";
	self.iTunesMediaIdentifier = @"movie";
	allowImageEditing = NO;
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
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
		self.label = self.titleField.text;
	}
}

- (IBAction)labelEditEnded:(id)sender
{
	if ( ![self.titleField.text isEqualToString:@""] )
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
			 @"title"		: self.titleField.text,
			 @"year"		: self.yearField.text,
			 @"director"	: self.directorField.text,
			 @"producer"	: self.producerField.text,
			 @"actor"		: self.actorField.text,
			 @"mediaID"		: self.iTunesMediaIdentifier // TODO: move mediaID to super-class
			 };
}

- (void)fillFieldsWithSelectedResultData
{
	[super fillFieldsWithSelectedResultData];
	
	[self.titleField setText:self.iTunesResult[@"trackName"]];
	[self.directorField setText:self.iTunesResult[@"artistName"]];
}


#pragma mark - Saving Wish

- (IBAction)saveWish:(id)sender
{
	[super saveWish:sender];
		
	self.wish.title = self.titleField.text;
	self.wish.director = self.directorField.text;
	self.wish.producer = self.producerField.text;
	self.wish.actors = self.actorField.text;
	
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
