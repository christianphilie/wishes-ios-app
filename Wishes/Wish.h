//
//  Wish.h
//  Wishes
//
//  Created by Christian Hoffmann on 25.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreData/CoreData.h>


@interface Wish : NSManagedObject

@property (nonatomic, retain) NSString * category;
@property (nonatomic, retain) NSDate * dateAdded;
@property (nonatomic, retain) NSDate * dateModified;
@property (nonatomic, retain) NSString * label;
@property (nonatomic, retain) NSString * link;
@property (nonatomic, retain) NSNumber * rating;
@property (nonatomic, retain) NSString * recommendedBy;
@property (nonatomic, retain) NSData * image;

@end
