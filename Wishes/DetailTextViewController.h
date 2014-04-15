//
//  DetailTextViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 01.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface DetailTextViewController : UIViewController <UITextViewDelegate>

@property (weak, nonatomic) IBOutlet UITextView *detailTextView;

@property (strong, nonatomic) NSString *detailText, *titleText;
@property (strong, nonatomic) UILabel *sourceLabel;

- (IBAction)clearPressed:(id)sender;

@end
