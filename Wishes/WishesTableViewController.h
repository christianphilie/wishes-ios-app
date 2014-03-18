//
//  WishesTableViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 08.02.14.
//  Copyright (c) 2014 Dave Durden Development. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "WishesOverviewViewController.h"

@interface WishesTableViewController : UITableViewController  <WishesOverviewViewController, UISearchBarDelegate>

@property (strong, nonatomic) NSFetchedResultsController *fetchedResultsController; //TODO: move to super-class

@property (weak, nonatomic) IBOutlet UISearchBar *searchBar;

@end
