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
	self.iTunesMediaIdentifier = @"ebook";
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

- (NSDictionary *)collectSearchInfos
{
	return @{
			 @"main"		: self.mainField.text,
			 @"author"		: self.authorField.text,
			 @"title"		: self.titleField.text,
			 @"year"		: self.yearField.text,
			 @"mediaID"		: self.iTunesMediaIdentifier // TODO: move mediaID to super-class
			 };
}

- (void)fillFieldsWithSelectedResultData
{
	[super fillFieldsWithSelectedResultData];
	
	[self.authorField setText:self.iTunesResult[@"artistName"]];
	[self.titleField setText:self.iTunesResult[@"trackName"]];
}


#pragma mark - Saving Wish

- (IBAction)saveWish:(id)sender
{
	[super saveWish:sender];
		
	self.wish.author = self.authorField.text;
	self.wish.title = self.titleField.text;
	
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
