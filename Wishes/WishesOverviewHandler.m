//
//  WishesOverviewHandler.m
//  Wishes
//
//  Created by Christian Hoffmann on 18.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "WishesOverviewHandler.h"
#import "WishesOverviewViewController.h"

@implementation WishesOverviewHandler

- (void)switchList:(NSString *)listName ofSender:(id)sender
{
	self.overviewViewController = sender;
	
	[self.overviewViewController performFetchForList:listName];
	
	[self.overviewViewController.titleButton setTitle:[NSString stringWithFormat:@"%@  ▾", listName] forState:UIControlStateNormal];
}

@end
