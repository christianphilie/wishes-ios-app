//
//  DDSelectionSegue.m
//  Wishes
//
//  Created by Christian Hoffmann on 26.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "SelectListSegue.h"

@implementation SelectListSegue

- (void)perform
{
	[[self sourceViewController] dismissViewControllerAnimated:YES completion:nil];
}

@end
