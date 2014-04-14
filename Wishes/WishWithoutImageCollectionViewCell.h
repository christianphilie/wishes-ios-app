//
//  WishWithoutImageCollectionViewCell.h
//  Wishes
//
//  Created by Christian Hoffmann on 14.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface WishWithoutImageCollectionViewCell : UICollectionViewCell

@property (weak, nonatomic) IBOutlet UIView *containerView;
@property (weak, nonatomic) IBOutlet UIImageView *iconView;
@property (weak, nonatomic) IBOutlet UILabel *label;

@property (weak, nonatomic) IBOutlet UIView *completedOverlay;

@property (weak, nonatomic) IBOutlet UIButton *deleteButton;

@end
