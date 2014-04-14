//
//  DDSelectCategoryViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 10.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AddWishCategorySelectionViewController.h"

@interface AddWishCategorySelectionViewController ()

@end

@implementation AddWishCategorySelectionViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
    
	NSString *category = wishesHandler.currentCategory;
	if (! ([category isEqualToString:@"All"] || [category isEqualToString:@"Biggest"]) )
	{
		UIViewController *addWishViewController = [[UIStoryboard storyboardWithName:@"MainStoryboard" bundle:nil] instantiateViewControllerWithIdentifier:[NSString stringWithFormat:@"Add%@WishViewController", category]];
		[self.navigationController pushViewController:addWishViewController animated:YES];
	}
	
	if (![[NSUserDefaults standardUserDefaults] stringForKey:@"added_first_item"]) {
		[self.navigationItem setTitle:@"Add Your First Wish"];
		self.navigationItem.leftBarButtonItem = nil;
	}
}

- (void)viewWillAppear:(BOOL)animated
{
	self.navigationController.navigationBar.tintColor = [UIColor blackColor];
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}


#pragma mark - IBActions

- (IBAction)cancel:(id)sender
{
	[self dismissViewControllerAnimated:YES completion:nil];
}

@end
