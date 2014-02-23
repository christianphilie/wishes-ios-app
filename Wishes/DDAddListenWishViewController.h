//
//  DDAddListenWishViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 23.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "ListenWish.h"

@interface DDAddListenWishViewController : UITableViewController

@property (weak, nonatomic) IBOutlet UILabel *titleLabel;
@property (weak, nonatomic) IBOutlet UITextField *artistField;
@property (weak, nonatomic) IBOutlet UITextField *albumField;
@property (weak, nonatomic) IBOutlet UITextField *yearField;

@property (strong, nonatomic) ListenWish *wish;

- (IBAction)saveWish:(id)sender;
- (IBAction)cancel:(id)sender;

@end
