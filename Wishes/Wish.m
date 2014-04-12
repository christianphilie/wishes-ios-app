//
//  Wish.m
//  Wishes
//
//  Created by Christian Hoffmann on 12.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "Wish.h"


@implementation Wish

@dynamic category;
@dynamic completed;
@dynamic dateAdded;
@dynamic dateLastModified;
@dynamic desc;
@dynamic genre;
@dynamic image;
@dynamic label;
@dynamic link;
@dynamic rating;
@dynamic recommendedBy;
@dynamic sublabel;
@dynamic thumbnail;
@dynamic title;
@dynamic dateLastOpened;
@dynamic archived;
@dynamic timesUnarchived;

- (void) awakeFromInsert
{
	self.dateAdded = [NSDate date];
	self.dateLastModified = [NSDate date];
	self.dateLastOpened = [NSDate date];
	
	self.rating = @1;
	self.timesUnarchived = @0;
	
	NSMutableString *categoryString = [NSMutableString stringWithString:NSStringFromClass([self class])];
	[categoryString replaceOccurrencesOfString:@"Wish" withString:@"" options:NSLiteralSearch range:NSMakeRange(0, [categoryString length])];
	self.category = categoryString;
}

@end
