//
//  WishesCollectionViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 03.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "WishesOverviewViewController.h"

@interface WishesCollectionViewController : UICollectionViewController <WishesOverviewViewController, UISearchBarDelegate, UIActionSheetDelegate>

@property (strong, nonatomic) NSFetchedResultsController *fetchedResultsController;

- (IBAction)showSearch:(id)sender;
@property (strong, nonatomic) UISearchBar *searchBar;

@property (strong, nonatomic) UIButton *currentDeleteButton;
@property (strong, nonatomic) NSIndexPath *indexPathToDelete;

@end
