//
//  DDMenuViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 26.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "WishesOverviewViewController.h"

@interface SelectListViewController : UITableViewController

- (IBAction)showSettings:(id)sender;
- (IBAction)done:(id)sender;

@property (assign, nonatomic) id <WishesOverviewViewController> overviewViewController;

@end
