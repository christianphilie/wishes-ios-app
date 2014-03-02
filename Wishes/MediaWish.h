//
//  MediaWish.h
//  Wishes
//
//  Created by Christian Hoffmann on 02.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreData/CoreData.h>
#import "Wish.h"


@interface MediaWish : Wish

@property (nonatomic, retain) NSMutableDictionary * iTunesResult;
@property (nonatomic, retain) NSString * title;
@property (nonatomic, retain) NSNumber * year;
@property (nonatomic, retain) NSString * quote;
@property (nonatomic, retain) NSString * genre;

@end
