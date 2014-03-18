//
//  DDAppDelegate.m
//  Wishes
//
//  Created by Christian Hoffmann on 08.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AppDelegate.h"

@interface AppDelegate()

@end

@implementation AppDelegate

@synthesize managedObjectContext = _managedObjectContext;
@synthesize managedObjectModel = _managedObjectModel;
@synthesize persistentStoreCoordinator = _persistentStoreCoordinator;

AppDelegate * appDelegate = nil;
UIStoryboard * mainStoryboard = nil;

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions
{
	// Set shortcut accessor for this AppDelegate
	appDelegate = self;

	[self setCategory:All];
	
	_colors = @{ 
				@"Default" : [UIColor colorWithRed:0.227 green:0.227 blue:0.227 alpha:1.0],
				@"Achieve" : [UIColor colorWithRed:1 green:0.831 blue:0.153 alpha:1.0],
				@"Do" : [UIColor colorWithRed:0.227 green:0.227 blue:0.227 alpha:1.0],
				@"Eat" : [UIColor colorWithRed:0.557 green:0.302 blue:0.91 alpha:1.0],
				@"Learn" : [UIColor colorWithRed:0.855 green:0.282 blue:0.855 alpha:1.0],
				@"Listen" : [UIColor colorWithRed:1.0 green:0.259 blue:0.322 alpha:1.0],
				@"Purchase" : [UIColor colorWithRed:0.337 green:0.859 blue:0.882 alpha:1.0],
				@"Read" : [UIColor colorWithRed:1 green:0.478 blue:0.114 alpha:1.0],
				@"Travel" : [UIColor colorWithRed:0.278 green:0.906 blue:0.263 alpha:1.0],
				@"Watch" : [UIColor colorWithRed:0.11 green:0.62 blue:0.969 alpha:1.0]
				};

	//TODO: Set iTunes Store Country on first launch
	// NSString *localeIdentifier = [[NSLocale currentLocale] localeIdentifier];

	self.window = [[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]];
	self.window.rootViewController = [[UIStoryboard storyboardWithName:@"MainStoryboard" bundle:nil] instantiateInitialViewController];
	[self.window makeKeyAndVisible];

    return YES;
}

- (void)applicationWillResignActive:(UIApplication *)application
{
	// Sent when the application is about to move from active to inactive state. This can occur for certain types of temporary interruptions (such as an incoming phone call or SMS message) or when the user quits the application and it begins the transition to the background state.
	// Use this method to pause ongoing tasks, disable timers, and throttle down OpenGL ES frame rates. Games should use this method to pause the game.
}

- (void)applicationDidEnterBackground:(UIApplication *)application
{
	// Use this method to release shared resources, save user data, invalidate timers, and store enough application state information to restore your application to its current state in case it is terminated later.
	// If your application supports background execution, this method is called instead of applicationWillTerminate: when the user quits.
}

- (void)applicationWillEnterForeground:(UIApplication *)application
{
	// Called as part of the transition from the background to the inactive state; here you can undo many of the changes made on entering the background.
}

- (void)applicationDidBecomeActive:(UIApplication *)application
{
	// Restart any tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
}

- (void)applicationWillTerminate:(UIApplication *)application
{
	// Saves changes in the application's managed object context before the application terminates.
	[self saveContext];
}


#pragma mark - Category functions

- (void)setCategory:(WishCategory)category
{
	switch (category) {
		case All:
			self.selectedCategory = @"All";
			self.selectedCategoryEntity = @"Wish";
			self.selectedCategoryTitle = @"Wishes";
			break;
		case Biggest:
			self.selectedCategory = self.selectedCategoryEntity = self.selectedCategoryTitle = @"Biggest";
			break;
		case Achieve:
			self.selectedCategory = self.selectedCategoryTitle = @"Achieve";
			self.selectedCategoryEntity = [NSString stringWithFormat:@"%@Wish", self.selectedCategory];
			break;
		case Do:
			self.selectedCategory = self.selectedCategoryTitle = @"Do";
			self.selectedCategoryEntity = [NSString stringWithFormat:@"%@Wish", self.selectedCategory];
			break;
		case Eat:
			self.selectedCategory = self.selectedCategoryTitle = @"Eat";
			self.selectedCategoryEntity = [NSString stringWithFormat:@"%@Wish", self.selectedCategory];
			break;
		case Learn:
			self.selectedCategory = self.selectedCategoryTitle = @"Learn";
			self.selectedCategoryEntity = [NSString stringWithFormat:@"%@Wish", self.selectedCategory];
			break;
		case Listen:
			self.selectedCategory = self.selectedCategoryTitle = @"Listen";
			self.selectedCategoryEntity = [NSString stringWithFormat:@"%@Wish", self.selectedCategory];
			break;
		case Purchase:
			self.selectedCategory = self.selectedCategoryTitle = @"Purchase";
			self.selectedCategoryEntity = [NSString stringWithFormat:@"%@Wish", self.selectedCategory];
			break;
		case Read:
			self.selectedCategory = self.selectedCategoryTitle = @"Read";
			self.selectedCategoryEntity = [NSString stringWithFormat:@"%@Wish", self.selectedCategory];
			break;
		case Travel:
			self.selectedCategory = self.selectedCategoryTitle = @"Travel";
			self.selectedCategoryEntity = [NSString stringWithFormat:@"%@Wish", self.selectedCategory];
			break;
		case Watch:
			self.selectedCategory = self.selectedCategoryTitle = @"Watch";
			self.selectedCategoryEntity = [NSString stringWithFormat:@"%@Wish", self.selectedCategory];
			break;
		default:
			break;
	}
}

- (UIColor *)colorForCategory:(WishCategory)category
{
	switch (category) {
		case All:
			return self.colors[@"Default"];
		case Biggest:
			return self.colors[@"Default"];
		case Achieve:
			return self.colors[@"Achieve"];
		case Do:
			return self.colors[@"Do"];
		case Eat:
			return self.colors[@"Eat"];
		case Learn:
			return self.colors[@"Learn"];
		case Listen:
			return self.colors[@"Listen"];
		case Purchase:
			return self.colors[@"Purchase"];
		case Read:
			return self.colors[@"Read"];
		case Travel:
			return self.colors[@"Travel"];
		case Watch:
			return self.colors[@"Watch"];
		default:
			return self.colors[@"Default"];
	}
}



#pragma mark - Core Data stack

- (void)saveContext
{
    NSError *error = nil;
    NSManagedObjectContext *managedObjectContext = self.managedObjectContext;
    if (managedObjectContext != nil) {
        if ([managedObjectContext hasChanges] && ![managedObjectContext save:&error]) {
			// Replace this implementation with code to handle the error appropriately.
			// abort() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
            NSLog(@"Unresolved error %@, %@", error, [error userInfo]);
            abort();
        }
    }
}

// Returns the managed object context for the application.
// If the context doesn't already exist, it is created and bound to the persistent store coordinator for the application.
- (NSManagedObjectContext *)managedObjectContext
{
    if (_managedObjectContext != nil) {
        return _managedObjectContext;
    }
    
    NSPersistentStoreCoordinator *coordinator = [self persistentStoreCoordinator];
    if (coordinator != nil) {
        _managedObjectContext = [[NSManagedObjectContext alloc] init];
        [_managedObjectContext setPersistentStoreCoordinator:coordinator];
    }
    return _managedObjectContext;
}

// Returns the managed object model for the application.
// If the model doesn't already exist, it is created from the application's model.
- (NSManagedObjectModel *)managedObjectModel
{
    if (_managedObjectModel != nil) {
        return _managedObjectModel;
    }
    NSURL *modelURL = [[NSBundle mainBundle] URLForResource:@"Wishes" withExtension:@"momd"];
    _managedObjectModel = [[NSManagedObjectModel alloc] initWithContentsOfURL:modelURL];
    return _managedObjectModel;
}

// Returns the persistent store coordinator for the application.
// If the coordinator doesn't already exist, it is created and the application's store added to it.
- (NSPersistentStoreCoordinator *)persistentStoreCoordinator
{
    if (_persistentStoreCoordinator != nil) {
        return _persistentStoreCoordinator;
    }
    
    NSURL *storeURL = [[self applicationDocumentsDirectory] URLByAppendingPathComponent:@"Wishes.sqlite"];
    
    NSError *error = nil;
    _persistentStoreCoordinator = [[NSPersistentStoreCoordinator alloc] initWithManagedObjectModel:[self managedObjectModel]];
    if (![_persistentStoreCoordinator addPersistentStoreWithType:NSSQLiteStoreType configuration:nil URL:storeURL options:nil error:&error]) {
        /*
         TODO: Replace this implementation with code to handle the error appropriately.
         
         abort() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
         
         Typical reasons for an error here include:
         * The persistent store is not accessible;
         * The schema for the persistent store is incompatible with current managed object model.
         Check the error message to determine what the actual problem was.
         
         
         If the persistent store is not accessible, there is typically something wrong with the file path. Often, a file URL is pointing into the application's resources directory instead of a writeable directory.
         
         If you encounter schema incompatibility errors during development, you can reduce their frequency by:
         * Simply deleting the existing store:
         [[NSFileManager defaultManager] removeItemAtURL:storeURL error:nil]
         
         * Performing automatic lightweight migration by passing the following dictionary as the options parameter:
         @{NSMigratePersistentStoresAutomaticallyOption:@YES, NSInferMappingModelAutomaticallyOption:@YES}
         
         Lightweight migration will only work for a limited set of schema changes; consult "Core Data Model Versioning and Data Migration Programming Guide" for details.
         
         */
        NSLog(@"Unresolved error %@, %@", error, [error userInfo]);
        abort();
    }
    
    return _persistentStoreCoordinator;
}

#pragma mark - Application's Documents directory

// Returns the URL to the application's Documents directory.
- (NSURL *)applicationDocumentsDirectory
{
    return [[[NSFileManager defaultManager] URLsForDirectory:NSDocumentDirectory inDomains:NSUserDomainMask] lastObject];
}


@end
