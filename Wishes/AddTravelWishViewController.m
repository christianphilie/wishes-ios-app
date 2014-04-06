//
//  AddTravelWishViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 02.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AddTravelWishViewController.h"

@interface AddTravelWishViewController ()

@end

@implementation AddTravelWishViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
	
	self.category = @"Travel";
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
	
	self.wish = (TravelWish *)self.wishToEdit;
	
	self.placeField.text = self.wish.place;
	self.poiField.text = self.wish.poi;
	self.cityField.text = self.wish.city;
	self.regionField.text = self.wish.region;
	self.stateOrcountryField.text = self.wish.stateOrCountry;
	self.continentField.text = self.wish.continent;
	
	if (![self.wish.address isEqualToString:@""])
		self.addressLabel.text = self.wish.address;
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
	self.wish.place = self.placeField.text;
	self.wish.city = self.cityField.text;
	self.wish.stateOrCountry = self.stateOrcountryField.text;
	self.wish.continent = self.continentField.text;
	self.wish.region = self.regionField.text;
	self.wish.poi = self.poiField.text;
	self.wish.address = self.addressLabel.text;
	self.wish.desc = self.descriptionLabel.text;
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
