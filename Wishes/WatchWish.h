//
//  WatchWish.h
//  Wishes
//
//  Created by Christian Hoffmann on 02.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreData/CoreData.h>
#import "MediaWish.h"


@interface WatchWish : MediaWish

@property (nonatomic, retain) NSString * actors;
@property (nonatomic, retain) NSString * desc;
@property (nonatomic, retain) NSString * director;
@property (nonatomic, retain) NSString * producer;
@property (nonatomic, retain) NSString * trailerLink;

@end
