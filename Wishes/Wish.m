//
//  Wish.m
//  Wishes
//
//  Created by Christian Hoffmann on 10.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "Wish.h"


@implementation Wish

@dynamic title;
@dynamic rating;
@dynamic dateAdded;
@dynamic dateModified;
@dynamic recommendedBy;

- (void) awakeFromInsert
{
    [super awakeFromInsert];
    [self setDateAdded:[NSDate date]];
	[self setDateModified:[NSDate date]];
}

@end
