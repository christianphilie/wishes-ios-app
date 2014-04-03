//
//  WishDetailViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 25.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "WishDetailViewController.h"
#import "Wish.h"

#import "AddWishViewController.h"

@interface WishDetailViewController ()

@end

@implementation WishDetailViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
    // Do any additional setup after loading the view.

	[self loadDetails];
}

- (void)viewWillAppear:(BOOL)animated
{
	[super viewWillAppear:animated];
	
	self.navigationController.navigationBar.tintColor = wishesHandler.categories[self.wish.category][@"color"];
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

- (IBAction)edit:(id)sender
{
	AddWishViewController *addWishViewController = [[UIStoryboard storyboardWithName:@"MainStoryboard" bundle:nil] instantiateViewControllerWithIdentifier:[NSString stringWithFormat:@"Add%@WishViewController", self.wish.category]];
	addWishViewController.wishToEdit = self.wish;
	[self.navigationController pushViewController:addWishViewController animated:YES];
}

- (IBAction)buyButtonPressed:(id)sender
{
	Wish *wish = self.wish;
	
	//TODO: Use affiliate link
	NSMutableString *location = [NSMutableString stringWithString:wish.link];
	[location replaceOccurrencesOfString:@"https"
							  withString:@"itms"
								 options:NSLiteralSearch
								   range:NSMakeRange(0, location.length)];
	[[UIApplication sharedApplication] openURL:[NSURL URLWithString:location]];
}


@end
