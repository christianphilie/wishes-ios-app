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

@property (strong, nonatomic) NSFetchedResultsController *fetchedResultsController;

- (IBAction)showSearch:(id)sender;
@property (strong, nonatomic) UIButton *titleButton;
@property (strong, nonatomic) UISearchBar *searchBar;

@property (strong, nonatomic) NSArray *leftBarButtonItems, *rightBarButtonItems;
@property (strong, nonatomic) UIView *titleView;

@property (weak, nonatomic) IBOutlet UIButton *floatingAddButton;

@end
