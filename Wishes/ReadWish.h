//
//  ReadWish.h
//  Wishes
//
//  Created by Christian Hoffmann on 25.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreData/CoreData.h>
#import "Wish.h"


@interface ReadWish : Wish

@property (nonatomic, retain) NSString * author;
@property (nonatomic, retain) NSString * desc;
@property (nonatomic, retain) NSString * genre;
@property (nonatomic, retain) NSString * publisher;
@property (nonatomic, retain) NSString * quote;
@property (nonatomic, retain) NSString * title;
@property (nonatomic, retain) NSNumber * year;

@end
