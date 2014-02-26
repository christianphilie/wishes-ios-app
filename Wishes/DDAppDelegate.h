//
//  DDAppDelegate.h
//  Wishes
//
//  Created by Christian Hoffmann on 08.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface DDAppDelegate : UIResponder <UIApplicationDelegate>

@property (strong, nonatomic) UIWindow *window;

@property (readonly, strong, nonatomic) NSManagedObjectContext *managedObjectContext;
@property (readonly, strong, nonatomic) NSManagedObjectModel *managedObjectModel;
@property (readonly, strong, nonatomic) NSPersistentStoreCoordinator *persistentStoreCoordinator;

- (void)saveContext;
- (NSURL *)applicationDocumentsDirectory;


@property (strong, nonatomic) UIColor *currentColor;
//TODO: make these readonly
@property (strong, nonatomic) UIColor *defaultColor;
@property (strong, nonatomic) UIColor *listenColor;

- (void)setCurrentColor:(UIColor *)newColor andOfViewController:(UIViewController *)viewController;


extern DDAppDelegate * appDelegate;
extern UIStoryboard * mainStoryboard;

@end
