//
//  DDViewWishViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 25.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "DDViewWishViewController.h"

@interface DDViewWishViewController ()

@end

@implementation DDViewWishViewController


- (void)viewDidLoad
{
    [super viewDidLoad];
    // Do any additional setup after loading the view.

	//TODO: set to respective category color
	self.navigationController.navigationBar.tintColor = COLOR_LISTEN;
	[appDelegate setGlobalColor:COLOR_LISTEN];

	[self loadDetails];
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

- (void)loadDetails
{
	self.label.text = self.wish.label;
	self.imageView.image = [UIImage imageWithData:self.wish.image];
}

@end
