//
//  DDWishlistViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 08.02.14.
//  Copyright (c) 2014 Dave Durden Development. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface DDWishlistViewController : UITableViewController  <NSFetchedResultsControllerDelegate>

@property (strong, nonatomic) NSFetchedResultsController *fetchedResultsController;
@property (strong, nonatomic) NSManagedObjectContext *managedObjectContext;

@property (weak, nonatomic) IBOutlet UIBarButtonItem *toggleViewTypeButton;

- (IBAction)toggleSideBar:(id)sender;
- (IBAction)toggleViewType:(id)sender;


@end
