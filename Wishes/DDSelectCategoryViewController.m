//
//  DDSelectCategoryViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 10.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "DDSelectCategoryViewController.h"
#import "DDAddWishViewController.h"

@interface DDSelectCategoryViewController ()

@end

@implementation DDSelectCategoryViewController

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) {
        // Custom initialization
    }
    return self;
}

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

- (IBAction)toggleSideBar:(id)sender
{
	if ( ![self.revealController isPresentationModeActive]) {
		[self.revealController enterPresentationModeAnimated:YES completion:nil];
	} else {
		[self.revealController resignPresentationModeEntirely:YES animated:YES completion:nil];
	}
}

@end
