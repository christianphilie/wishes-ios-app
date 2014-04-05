//
//  WishDetailViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 25.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "Wish.h"

@interface WishDetailViewController : UIViewController <UITableViewDataSource, UITableViewDelegate>

@property (weak, nonatomic) IBOutlet UIImageView *imageView;
@property (weak, nonatomic) IBOutlet UITableView *tableView;

@property (strong, nonatomic) Wish *wish;
@property (strong, nonatomic) NSMutableArray *parameters;

- (IBAction)edit:(id)sender;
- (IBAction)buyButtonPressed:(id)sender;

@end
