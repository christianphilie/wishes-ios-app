//
//  ReadWish.m
//  Wishes
//
//  Created by Christian Hoffmann on 25.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "ReadWish.h"


@implementation ReadWish

@dynamic author;
@dynamic desc;
@dynamic genre;
@dynamic publisher;
@dynamic quote;
@dynamic title;
@dynamic year;

- (void) awakeFromInsert
{
	[super awakeFromInsert];
	self.category = @"Read";
}

@end
