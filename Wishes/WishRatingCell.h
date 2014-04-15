//
//  WishRatingCell.h
//  Wishes
//
//  Created by Christian Hoffmann on 06.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "Wish.h"

@interface WishRatingCell : UITableViewCell

@property (strong, nonatomic) Wish *wish;

@property (weak, nonatomic) IBOutlet UIView *ratingView;
- (IBAction)starPressed:(id)sender;
- (void)changeRating:(NSNumber *)rating;

@property (weak, nonatomic) IBOutlet UIView *seperator;

@end
