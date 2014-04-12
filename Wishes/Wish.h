//
//  Wish.h
//  Wishes
//
//  Created by Christian Hoffmann on 12.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreData/CoreData.h>


@interface Wish : NSManagedObject

@property (nonatomic, retain) NSString * category;
@property (nonatomic, retain) NSNumber * completed;
@property (nonatomic, retain) NSDate * dateAdded;
@property (nonatomic, retain) NSDate * dateLastModified;
@property (nonatomic, retain) NSString * desc;
@property (nonatomic, retain) NSString * genre;
@property (nonatomic, retain) NSData * image;
@property (nonatomic, retain) NSString * label;
@property (nonatomic, retain) NSString * link;
@property (nonatomic, retain) NSNumber * rating;
@property (nonatomic, retain) NSString * recommendedBy;
@property (nonatomic, retain) NSString * sublabel;
@property (nonatomic, retain) NSData * thumbnail;
@property (nonatomic, retain) NSString * title;
@property (nonatomic, retain) NSDate * dateLastOpened;
@property (nonatomic, retain) NSNumber * archived;
@property (nonatomic, retain) NSNumber * timesUnarchived;

@end
