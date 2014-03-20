//
//  HiddenTableViewCell.m
//  Wishes
//
//  Created by Christian Hoffmann on 20.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "HiddenTableViewCell.h"

@implementation HiddenTableViewCell

- (void)addSubview:(UIView *)view
{
    // The separator has a height of 0.5pt on a retina display and 1pt on non-retina.
    // Prevent subviews with this height from being added.
    if (CGRectGetHeight(view.frame)*[UIScreen mainScreen].scale == 1)
    {
        return;
    }
	
    [super addSubview:view];
}

@end
