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
	NSString *currentListName = [self.sourceViewController currentListName];
	
	[[self.sourceViewController navigationController] setViewControllers:@[[self destinationViewController]] animated:NO];
	[self.destinationViewController setManagedObjectContext:[self.sourceViewController managedObjectContext]];
	
	//TODO: [self.destinationViewController performFetchForEntity:currentListName];
}

@end
