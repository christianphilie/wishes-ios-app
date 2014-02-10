//
//  DDAddWishViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 09.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "ListenWish.h"

@interface DDAddWishViewController : UIViewController

@property (weak, nonatomic) IBOutlet UITextField *artistField;
@property (weak, nonatomic) IBOutlet UITextField *albumField;
@property (weak, nonatomic) IBOutlet UITextField *yearField;
@property (weak, nonatomic) IBOutlet UISlider *ratingSlider;
@property (weak, nonatomic) IBOutlet UITextField *recommendedByField;

@property (strong, nonatomic) ListenWish *wish;

- (IBAction)saveWish:(id)sender;
- (IBAction)cancel:(id)sender;

@end
