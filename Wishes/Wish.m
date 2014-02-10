//
//  Wish.m
//  Wishes
//
//  Created by Christian Hoffmann on 10.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "Wish.h"


@implementation Wish

@dynamic dateAdded;
@dynamic dateModified;
@dynamic rating;
@dynamic recommendedBy;
@dynamic title;

- (void) awakeFromInsert {

	self.dateAdded = [NSDate date];
	self.dateModified = [NSDate date];
}

@end
