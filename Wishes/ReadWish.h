//
//  ReadWish.h
//  Wishes
//
//  Created by Christian Hoffmann on 02.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreData/CoreData.h>
#import "MediaWish.h"


@interface ReadWish : MediaWish

@property (nonatomic, retain) NSString * author;
@property (nonatomic, retain) NSString * desc;
@property (nonatomic, retain) NSString * publisher;

@end
