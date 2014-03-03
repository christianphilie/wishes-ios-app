//
//  DDWishlistViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 08.02.14.
//  Copyright (c) 2014 Dave Durden Development. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface AllWishesTableViewController : UITableViewController  <NSFetchedResultsControllerDelegate, UISearchDisplayDelegate, UISearchBarDelegate>

@property (strong, nonatomic) NSFetchedResultsController *fetchedResultsController;
@property (strong, nonatomic) NSManagedObjectContext *managedObjectContext;

- (IBAction)edit:(id)sender;

@end
