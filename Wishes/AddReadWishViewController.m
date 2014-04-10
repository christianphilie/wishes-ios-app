//
//  AddReadWishViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 19.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AddReadWishViewController.h"

@interface AddReadWishViewController ()

@end

@implementation AddReadWishViewController


#pragma mark - View functions

- (void)viewDidLoad
{
    [super viewDidLoad];
	
	self.category = @"Read";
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
	
	self.wish = (ReadWish *)self.wishToEdit;
	
	self.authorField.text = self.wish.author;
	self.titleField.text = self.wish.title;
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
		NSArray *fields = @[self.authorField.text, self.titleField.text];
		NSString *seperator = @"";
		if (![fields[0] isEqualToString:@""] && ![fields[1] isEqualToString:@""]) {
			seperator = @" - ";
		}
		
		self.label = [NSString stringWithFormat:@"%@%@%@", self.authorField.text, seperator, self.titleField.text];
	}
}

- (IBAction)labelEditEnded:(id)sender
{
	if ( ![self.authorField.text isEqualToString:@""] && ![self.titleField.text isEqualToString:@""] )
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
	
	[self.authorField setText:self.iTunesResult[@"artistName"]];
	[self.titleField setText:self.iTunesResult[@"trackName"]];
	
	[self.mainField setText:[NSString stringWithFormat:@"%@ - %@", self.authorField.text, self.titleField.text]];
}


#pragma mark - Saving Wish

- (IBAction)savePressed:(id)sender
{
	[super savePressed:sender];
}

- (void)prepareWishForSave
{
	[super prepareWishForSave];
	
	self.wish.author = self.authorField.text;
	self.wish.title = self.titleField.text;
	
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
