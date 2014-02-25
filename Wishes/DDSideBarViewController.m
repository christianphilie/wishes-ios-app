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

- (void)viewDidLoad
{
    [super viewDidLoad];
    // Do any additional setup after loading the view.

	[self.revealController setMinimumWidth:200.0 maximumWidth:200.0 forViewController:self];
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

@end
