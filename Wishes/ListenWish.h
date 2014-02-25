//
//  ListenWish.h
//  Wishes
//
//  Created by Christian Hoffmann on 25.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreData/CoreData.h>
#import "Wish.h"


@interface ListenWish : Wish

@property (nonatomic, retain) NSString * album;
@property (nonatomic, retain) NSString * artist;
@property (nonatomic, retain) NSString * genre;
@property (nonatomic, retain) NSString * track;
@property (nonatomic, retain) NSNumber * year;

@end
