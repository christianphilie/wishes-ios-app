//
//  WishesHandler.h
//  Wishes
//
//  Created by Christian Hoffmann on 19.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface WishesHandler : NSObject

@property (strong, nonatomic) NSManagedObjectContext *managedObjectContext;
@property (strong, nonatomic) NSManagedObjectModel *managedObjectModel;

// Designated initializer
- (instancetype)initWithManagedObjectContext:(NSManagedObjectContext *)context managedObjectModel:(NSManagedObjectModel *)model;

@property (readonly, strong, nonatomic) NSDictionary *categories;
@property (strong, nonatomic) NSString *currentCategory;

@end
