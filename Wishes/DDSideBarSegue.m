//
//  DDSideBarSegue.m
//  Wishes
//
//  Created by Christian Hoffmann on 25.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "DDSideBarSegue.h"

@implementation DDSideBarSegue

- (void)perform {

	[(id)[[appDelegate sideBarViewController] revealController] setFrontViewController:[mainStoryboard instantiateViewControllerWithIdentifier:[self identifier]] focusAfterChange:YES completion:nil];
}

@end
