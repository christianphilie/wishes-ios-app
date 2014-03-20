//
//  WishesOverviewViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 04.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <Foundation/Foundation.h>

@protocol WishesOverviewViewController <NSObject, NSFetchedResultsControllerDelegate>

@property (strong, nonatomic) NSManagedObjectContext *managedObjectContext;

- (void)switchList:(NSString *)category;

@property (strong, nonatomic) NSFetchedResultsController *fetchedResultsController;

- (IBAction)showSearch:(id)sender;

@property (strong, nonatomic) UIButton *titleButton;

@property (strong, nonatomic) NSArray *leftBarButtonItems, *rightBarButtonItems;
@property (strong, nonatomic) UIView *titleView;

@property (strong, nonatomic) UIButton *floatingAddButton;

@end
