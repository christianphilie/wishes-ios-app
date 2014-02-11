//
//  DDSideBarViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 11.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "DDSideBarViewController.h"

@interface DDSideBarViewController ()

@end

@implementation DDSideBarViewController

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

	[self.revealController setMinimumWidth:50.0 maximumWidth:200.0 forViewController:self];
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}


- (void)tableView:(UITableView *)tableView didHighlightRowAtIndexPath:(NSIndexPath *)indexPath
{
	if (indexPath.section == 0) {
		[self switchToViewControllerWithIdentifier:@"AddNavigationController"];
	} else if (indexPath.section == 1) {
		switch (indexPath.row) {
			case 0:
				break;
			case 1:
				[self switchToViewControllerWithIdentifier:@"WishlistNavigationController"];
				break;

			default:
				break;
		}
	}
}


#pragma mark - Helper methods

- (void)switchToViewControllerWithIdentifier:(NSString *)identifier
{
	[(id)self.revealController setFrontViewController:[mainStoryboard instantiateViewControllerWithIdentifier:identifier] focusAfterChange:YES completion:nil];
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

@end
