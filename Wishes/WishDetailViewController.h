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

@property (strong, nonatomic) Wish *wish;
@property (strong, nonatomic) NSMutableArray *parameters;
@property (strong, nonatomic) UIImage *image;


@property (strong, nonatomic) IBOutlet UIView *backgroundView;

@property (weak, nonatomic) IBOutlet UITableView *tableView;
@property (weak, nonatomic) IBOutlet UIToolbar *toolbar;

@property (weak, nonatomic) IBOutlet UIBarButtonItem *linkButton;
@property (weak, nonatomic) IBOutlet UIBarButtonItem *checkButton;

- (IBAction)edit:(id)sender;

- (IBAction)deletePressed:(id)sender;
- (IBAction)actionPressed:(id)sender;
- (IBAction)linkPressed:(id)sender;
- (IBAction)checkPressed:(id)sender;

@end
