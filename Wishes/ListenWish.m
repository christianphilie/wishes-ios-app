//
//  ListenWish.m
//  Wishes
//
//  Created by Christian Hoffmann on 25.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "ListenWish.h"


@implementation ListenWish

@dynamic album;
@dynamic artist;
@dynamic genre;
@dynamic track;
@dynamic year;

- (void) awakeFromInsert
{
	[super awakeFromInsert];
	self.category = @"Listen";
}

@end
