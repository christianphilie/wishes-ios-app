//
//  AddPurchaseWishViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 01.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AddPurchaseWishViewController.h"

@interface AddPurchaseWishViewController ()

@end

@implementation AddPurchaseWishViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
	
	self.category = @"Purchase";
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
	
	self.wish = (PurchaseWish *)self.wishToEdit;
	
	self.manufacturerField.text = self.wish.manufacturer;
	self.retailerField.text = self.wish.retailer;
	if (![self.wish.desc isEqualToString:@""])
		self.descriptionLabel.text = self.wish.desc;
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
	self.wish.retailer = self.retailerField.text;
	self.wish.manufacturer = self.manufacturerField.text;
	self.wish.desc = [self.descriptionLabel.text isEqualToString:self.descriptionLabel.restorationIdentifier] ? @"" : self.descriptionLabel.text;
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
