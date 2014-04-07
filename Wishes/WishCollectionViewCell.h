//
//  WishCollectionViewCell.h
//  Wishes
//
//  Created by Christian Hoffmann on 03.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface WishCollectionViewCell : UICollectionViewCell

@property (weak, nonatomic) IBOutlet UIImageView *imageView;

@property (weak, nonatomic) IBOutlet UIView *altView;
@property (weak, nonatomic) IBOutlet UIImageView *altImageView;
@property (weak, nonatomic) IBOutlet UILabel *altLabel;

@property (weak, nonatomic) IBOutlet UIView *completedOverlay;

@property (weak, nonatomic) IBOutlet UIButton *deleteButton;

@end
