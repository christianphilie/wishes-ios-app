//
//  TravelWish.h
//  Wishes
//
//  Created by Christian Hoffmann on 04.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreData/CoreData.h>
#import "Wish.h"


@interface TravelWish : Wish

@property (nonatomic, retain) NSString * address;
@property (nonatomic, retain) NSString * continent;
@property (nonatomic, retain) id location;
@property (nonatomic, retain) NSString * poi;
@property (nonatomic, retain) NSString * region;
@property (nonatomic, retain) NSString * stateOrCountry;
@property (nonatomic, retain) NSString * place;
@property (nonatomic, retain) NSString * city;

@end
