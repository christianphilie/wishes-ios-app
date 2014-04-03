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
    // Do any additional setup after loading the view.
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
