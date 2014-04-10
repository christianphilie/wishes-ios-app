//
//  AddDoWishViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 06.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AddDoWishViewController.h"

@interface AddDoWishViewController ()

@end

@implementation AddDoWishViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
	
	self.category = @"Do";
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
	
	self.wish = (DoWish *)self.wishToEdit;
	
	self.categoryField.text = self.wish.genre;
	if (![self.wish.desc isEqualToString:@""])
		self.descriptionLabel.text = self.wish.desc;
	if (![self.wish.notes isEqualToString:@""])
		self.notesLabel.text = self.wish.notes;
}



#pragma mark - Editing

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
	
	//TODO: [self.mainField setText:self.wikimediaResult[@"artistName"]];
}


#pragma mark - Saving Wish

- (IBAction)savePressed:(id)sender
{
	[super savePressed:sender];
}

- (void)prepareWishForSave
{
	[super prepareWishForSave];
	
	self.wish.label = self.mainField.text;
	self.wish.genre = self.categoryField.text;
	self.wish.desc = [self.descriptionLabel.text isEqualToString:self.descriptionLabel.restorationIdentifier] ? @"" : self.descriptionLabel.text;
	self.wish.notes = [self.notesLabel.text isEqualToString:self.notesLabel.restorationIdentifier] ? @"" : self.notesLabel.text;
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
