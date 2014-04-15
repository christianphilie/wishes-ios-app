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
    // prevent seperators from being added
    if ([UIScreen mainScreen].scale * CGRectGetHeight(view.frame)  == 1)
        return;
	
    [super addSubview:view];
}

@end
