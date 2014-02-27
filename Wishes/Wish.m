//
//  Wish.m
//  Wishes
//
//  Created by Christian Hoffmann on 25.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "Wish.h"


@implementation Wish

@dynamic category;
@dynamic dateAdded;
@dynamic dateModified;
@dynamic label;
@dynamic link;
@dynamic rating;
@dynamic recommendedBy;
@dynamic image;

- (void) awakeFromInsert
{
	self.dateAdded = [NSDate date];
	self.dateModified = [NSDate date];
	self.link = @""; //TODO: implement
}

@end
