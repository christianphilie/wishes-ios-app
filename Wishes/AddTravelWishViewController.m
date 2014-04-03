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

- (NSDictionary *)collectSearchInfos
{
	return @{ @"main" : self.mainField.text};
}

- (void)fillFieldsWithSelectedResultData
{
	[super fillFieldsWithSelectedResultData];
	
	//TODO: [self.mainField setText:self.wikimediaResult[@"artistName"]];
}


#pragma mark - Saving Wish

- (IBAction)saveWish:(id)sender
{
	[super saveWish:sender];
	
	self.wish.label = self.mainField.text;
	self.wish.place = self.placeField.text;
	self.wish.city = self.cityField.text;
	self.wish.stateOrCountry = self.stateOrcountryField.text;
	self.wish.continent = self.continentField.text;
	self.wish.region = self.regionField.text;
	self.wish.poi = self.poiField.text;
	self.wish.address = self.addressLabel.text;
	self.wish.desc = self.descriptionLabel.text;
	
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
