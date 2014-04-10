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
	allowImageEditing = NO;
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
	
	self.wish = (WatchWish *)self.wishToEdit;
	
	self.titleField.text = self.wish.title;
	self.directorField.text = self.wish.director;
	self.producerField.text = self.wish.producer;
	self.actorField.text = self.wish.actors;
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

- (void)fillFieldsWithSelectedResultData
{
	[super fillFieldsWithSelectedResultData];
	
	[self.titleField setText:self.iTunesResult[@"trackName"]];
	[self.directorField setText:self.iTunesResult[@"artistName"]];
	
	[self.mainField setText:[NSString stringWithFormat:@"%@ (%@)", self.titleField.text, self.yearField.text]];
}


#pragma mark - Saving Wish

- (IBAction)savePressed:(id)sender
{
	[super savePressed:sender];
}

- (void)prepareWishForSave
{
	[super prepareWishForSave];
	
	self.wish.title = self.titleField.text;
	self.wish.director = self.directorField.text;
	self.wish.producer = self.producerField.text;
	self.wish.actors = self.actorField.text;
	
	self.wish.link = self.iTunesResult[@"trackViewUrl"]; //TODO: use affiliate link
	NSLog(@"self.iTunesResult[@trackViewUrl]: %@", self.iTunesResult[@"trackViewUrl"]);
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
