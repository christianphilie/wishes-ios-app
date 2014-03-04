//
//  WishesOverviewViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 04.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <Foundation/Foundation.h>

@protocol WishesOverviewViewController <NSObject>
//TODO: implement other protocols (delegates) here

- (void)performFetchForEntity:(NSString *)entityName;

@end
