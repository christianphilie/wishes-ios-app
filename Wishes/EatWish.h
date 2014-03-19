//
//  EatWish.h
//  Wishes
//
//  Created by Christian Hoffmann on 19.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreData/CoreData.h>
#import "Wish.h"


@interface EatWish : Wish

@property (nonatomic, retain) NSString * recipe;
@property (nonatomic, retain) NSString * ingredients;

@end
