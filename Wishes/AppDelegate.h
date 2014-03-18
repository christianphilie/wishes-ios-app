//
//  DDAppDelegate.h
//  Wishes
//
//  Created by Christian Hoffmann on 08.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface AppDelegate : UIResponder <UIApplicationDelegate>

@property (strong, nonatomic) UIWindow *window;

@property (readonly, strong, nonatomic) NSManagedObjectContext *managedObjectContext;
@property (readonly, strong, nonatomic) NSManagedObjectModel *managedObjectModel;
@property (readonly, strong, nonatomic) NSPersistentStoreCoordinator *persistentStoreCoordinator;

- (void)saveContext;
- (NSURL *)applicationDocumentsDirectory;


typedef NS_ENUM(NSInteger, WishCategory) { //TODO: create multidimensional dictionary with entity, title & color instead
    All = 0,
	Biggest = 1,
    Achieve = 2,
	Do = 3,
	Eat = 4,
	Learn = 5,
	Listen = 6,
	Purchase = 7,
	Read = 8,
	Travel = 9,
	Watch = 10
};

- (void)setCategory:(WishCategory)category;

@property (strong, nonatomic) NSString *selectedCategory;
@property (strong, nonatomic) NSString *selectedCategoryTitle;
@property (strong, nonatomic) NSString *selectedCategoryEntity;

@property (strong, nonatomic) NSDictionary *colors;
- (UIColor *)colorForCategory:(WishCategory)category;

extern AppDelegate * appDelegate;

@end
