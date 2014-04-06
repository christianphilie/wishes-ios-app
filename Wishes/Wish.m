//
//  Wish.m
//  Wishes
//
//  Created by Christian Hoffmann on 19.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "Wish.h"


@implementation Wish

@dynamic category;
@dynamic dateAdded;
@dynamic dateModified;
@dynamic image;
@dynamic thumbnail;
@dynamic label;
@dynamic link;
@dynamic rating;
@dynamic recommendedBy;
@dynamic genre;
@dynamic title;
@dynamic completed;
@dynamic desc;

- (void) awakeFromInsert
{
	self.dateAdded = [NSDate date];
	self.dateModified = [NSDate date];
	
	self.label = @"";
	self.rating = @1;
	
	self.link = @""; //TODO: implement
	
	NSMutableString *categoryString = [NSMutableString stringWithString:NSStringFromClass([self class])];
	[categoryString replaceOccurrencesOfString:@"Wish" withString:@"" options:NSLiteralSearch range:NSMakeRange(0, [categoryString length])];
	self.category = categoryString;
}

@end
