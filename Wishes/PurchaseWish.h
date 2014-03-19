//
//  PurchaseWish.h
//  Wishes
//
//  Created by Christian Hoffmann on 19.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreData/CoreData.h>
#import "Wish.h"


@interface PurchaseWish : Wish

@property (nonatomic, retain) NSString * retailer;
@property (nonatomic, retain) NSString * manufacturer;

@end
