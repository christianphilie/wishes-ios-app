//
//  WishesCollectionViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 03.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "WishesOverviewViewController.h"

@interface WishesCollectionViewController : UICollectionViewController <WishesOverviewViewController, UISearchBarDelegate>

@property (strong, nonatomic) NSFetchedResultsController *fetchedResultsController; //TODO: move to super-class

@property (strong, nonatomic) UIButton *titleButton;
@property (strong, nonatomic) UISearchBar *searchBar;

@property (strong, nonatomic) NSArray *leftBarButtonItems, *rightBarButtonItems;
@property (strong, nonatomic) UIView *titleView;

@end
