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
}

- (void)viewWillAppear:(BOOL)animated
{
	self.navigationController.navigationBar.tintColor = [[UINavigationBar appearance] tintColor];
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
