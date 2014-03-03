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

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

/*
#pragma mark - Segue

- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
	if ([[segue identifier] isEqualToString:@"addListenWish"]) {
		DDAddWishViewController *addWishViewController = (DDAddWishViewController *)[segue destinationViewController];
	}
	
}
 
 */


#pragma mark - IBActions

- (IBAction)cancel:(id)sender
{
	[self dismissViewControllerAnimated:YES completion:nil];
}

@end
