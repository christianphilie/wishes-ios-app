//
//  AddEatWishViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 01.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AddEatWishViewController.h"

@interface AddEatWishViewController ()

@end

@implementation AddEatWishViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
	
	self.category = @"Eat";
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
	
	self.wish = (EatWish *)self.wishToEdit;
	
	self.cuisineField.text = self.wish.genre;
	if (![self.wish.ingredients isEqualToString:@""])
		self.ingredientsLabel.text = self.wish.ingredients;
	if (![self.wish.recipe isEqualToString:@""])
		self.recipeLabel.text = self.wish.recipe;
	if (![self.wish.desc isEqualToString:@""])
		self.notesLabel.text = self.wish.desc;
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
	self.wish.genre = self.cuisineField.text;
	self.wish.ingredients = [self.ingredientsLabel.text isEqualToString:self.ingredientsLabel.restorationIdentifier] ? @"" : self.ingredientsLabel.text;
	self.wish.recipe = [self.recipeLabel.text isEqualToString:self.recipeLabel.restorationIdentifier] ? @"" : self.recipeLabel.text;
	self.wish.desc = [self.notesLabel.text isEqualToString:self.notesLabel.restorationIdentifier] ? @"" : self.notesLabel.text;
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
