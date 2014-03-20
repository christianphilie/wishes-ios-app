//
//  ChangeViewSegue.m
//  Wishes
//
//  Created by Christian Hoffmann on 04.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "ChangeViewSegue.h"
#import "WishesOverviewViewController.h"

@implementation ChangeViewSegue

- (void)perform
{
	[self.destinationViewController setManagedObjectContext:[self.sourceViewController managedObjectContext]];
	[[self.sourceViewController navigationController] setViewControllers:@[[self destinationViewController]] animated:YES];
}

@end
