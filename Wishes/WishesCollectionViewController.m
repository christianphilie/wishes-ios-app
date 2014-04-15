//
//  WishesCollectionViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 03.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "WishesCollectionViewController.h"

#import "WishDetailViewController.h"
#import "SelectListViewController.h"

#import "WishCollectionViewCell.h"
#import "WishWithoutImageCollectionViewCell.h"
#import "WishCollectionViewHeader.h"

#import "Wish.h"
#import "MediaWish.h"

@interface WishesCollectionViewController () {
	
	float floatingButtonYPosition;
}

@property (strong, nonatomic) UISearchBar *searchBar;

@property (strong, nonatomic) UIButton *currentDeleteButton;
@property (strong, nonatomic) NSIndexPath *indexPathToDelete;

@end

@implementation WishesCollectionViewController

@synthesize managedObjectContext;

@synthesize titleButton;
@synthesize leftBarButtonItems, rightBarButtonItems;
@synthesize titleView;
@synthesize floatingAddButton;

NSMutableArray *_objectChanges, *_sectionChanges;

- (void)viewDidLoad
{
    [super viewDidLoad];
    // Do any additional setup after loading the view.

	self.managedObjectContext = appDelegate.managedObjectContext;
	_objectChanges = [[NSMutableArray alloc] init];
	_sectionChanges = [[NSMutableArray alloc] init];
	
	
	// Add title button
	self.titleButton = [UIButton buttonWithType:UIButtonTypeRoundedRect];
	[self.titleButton addTarget:self action:@selector(showSelectListViewController) forControlEvents:UIControlEventTouchUpInside];
	[self.titleButton setTitle:[NSString stringWithFormat:@"%@  ▾", wishesHandler.categories[wishesHandler.currentCategory][@"title"]] forState:UIControlStateNormal];
	self.titleButton.titleLabel.font = [UIFont boldSystemFontOfSize:[UIFont labelFontSize]];
	self.titleButton.frame = CGRectMake(0, 0, 120, 40);
	self.navigationItem.titleView = self.titleButton;
	
	// Add floating button
	floatingButtonYPosition = [UIScreen mainScreen].bounds.size.height - 80.0;
	self.floatingAddButton = [UIButton buttonWithType:UIButtonTypeCustom];
    self.floatingAddButton.frame = CGRectMake(118.0, floatingButtonYPosition, 89.0, 89.0);
    self.floatingAddButton.backgroundColor = [UIColor clearColor];
    [self.floatingAddButton setImage:[UIImage imageNamed:@"AddButton"] forState:UIControlStateNormal];
    [self.floatingAddButton addTarget:self action:@selector(showAddNavigationController) forControlEvents:UIControlEventTouchDown];
    [self.view insertSubview:self.floatingAddButton aboveSubview:self.view];
	
	// Prepare search bar
	self.searchBar = [[UISearchBar alloc] initWithFrame:CGRectMake(0, 0, CGRectGetWidth(self.view.frame), 44)];
	self.searchBar.autocorrectionType = UITextAutocorrectionTypeNo;
	self.searchBar.delegate = self;
	self.titleView = self.navigationItem.titleView;
	self.leftBarButtonItems = self.navigationItem.leftBarButtonItems;
	self.rightBarButtonItems = self.navigationItem.rightBarButtonItems;
	
	// Set LongPressGestureRecognizer to display delete buttons
	UILongPressGestureRecognizer *longPressGestureRecognizer = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(displayDeleteButton:)];
    longPressGestureRecognizer.minimumPressDuration = 0.75;
    [self.collectionView addGestureRecognizer:longPressGestureRecognizer];
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

- (void)viewWillAppear:(BOOL)animated
{
	[super viewWillAppear:animated];
	
	[self performFetchForCurrentState];
	
	self.navigationController.navigationBar.tintColor = wishesHandler.categories[wishesHandler.currentCategory][@"color"];
}

- (void)viewDidAppear:(BOOL)animated
{
	if (![[NSUserDefaults standardUserDefaults] stringForKey:@"added_first_item"])
		[self showAddNavigationController];
}

#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.

	if ([segue.destinationViewController isKindOfClass:[WishDetailViewController class]]) {
		NSIndexPath *selectedIndexPath = [[self.collectionView indexPathsForSelectedItems] lastObject];
		Wish *selectedWish = [self.fetchedResultsController objectAtIndexPath:selectedIndexPath];

		WishDetailViewController *dvc = (WishDetailViewController *)[segue destinationViewController];
		dvc.wish = selectedWish;
	}
}

- (void)showAddNavigationController
{
	UINavigationController *addNavigationController = [self.storyboard instantiateViewControllerWithIdentifier:@"AddNavigationController"];
    
	[addNavigationController setModalPresentationStyle:UIModalPresentationFullScreen];
	[self presentViewController:addNavigationController animated:YES completion:nil];
}

- (void)showSelectListViewController
{
	UINavigationController *selectListNavigationController = [self.storyboard instantiateViewControllerWithIdentifier:@"SelectListNavigationController"];
    SelectListViewController *selectListViewController = (SelectListViewController *)[selectListNavigationController topViewController];
    
    selectListViewController.overviewViewController = self;
    
	[selectListNavigationController setModalPresentationStyle:UIModalPresentationFullScreen];
	[self presentViewController:selectListNavigationController animated:YES completion:nil];
}

- (void)switchList:(NSString *) category
{
	wishesHandler.currentPredicate = nil;
	wishesHandler.currentCategory = category;
	
	if ([category isEqualToString:@"Biggest"])
	{
		NSEntityDescription *entity = [NSEntityDescription entityForName:wishesHandler.categories[@"All"][@"entity"] inManagedObjectContext:self.managedObjectContext];
		[self.fetchedResultsController.fetchRequest setEntity:entity];
		
		NSPredicate *predicate = [NSPredicate predicateWithFormat:@"(rating == %d)", 6];
		[self.fetchedResultsController.fetchRequest setPredicate:predicate];
		wishesHandler.currentPredicate = predicate;
	}
	
	[self performFetchForCurrentState];
}


#pragma mark - Collection View data source & delegate

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView
{
	// Return the number of sections.
	return [[self.fetchedResultsController sections] count];
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section
{
	// Return the number of rows in the section.
	id <NSFetchedResultsSectionInfo> sectionInfo = [self.fetchedResultsController sections][section];
	return [sectionInfo numberOfObjects];
}

- (UICollectionReusableView *)collectionView:(UICollectionView *)collectionView viewForSupplementaryElementOfKind:(NSString *)kind atIndexPath:(NSIndexPath *)indexPath
{
	WishCollectionViewHeader *headerCell = (WishCollectionViewHeader *)[collectionView dequeueReusableSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:@"WishCollectionViewHeader" forIndexPath:indexPath];
	
	id <NSFetchedResultsSectionInfo> sectionInfo = [self.fetchedResultsController sections][indexPath.section];
	headerCell.label.text = sectionInfo.name;
	headerCell.label.textColor = wishesHandler.categories[sectionInfo.name][@"color"];
		
	return headerCell;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath
{
	Wish *wish = [self.fetchedResultsController objectAtIndexPath:indexPath];
	
	if (wish.thumbnail)
	{
		WishCollectionViewCell *cell = [self.collectionView dequeueReusableCellWithReuseIdentifier:@"WishCollectionViewCell" forIndexPath:indexPath];
		
		if ([wish isKindOfClass:[MediaWish class]])
			cell.imageView.image = [UIImage imageWithData:wish.thumbnail];
		else
			cell.imageView.image = [WishesHandler imageWithWhiteBorderFromImage:[UIImage imageWithData:wish.thumbnail] andBorderWidth:COLLECTION_VIEW_BORDER_WIDTH];
		
		cell.deleteButton.alpha = 0.0;
		cell.completedOverlay.hidden = ![wish.completed boolValue];
		
		[WishesHandler addShadow:cell.imageView];
		
		return cell;
	}
	else
	{
		WishWithoutImageCollectionViewCell *cell = [self.collectionView dequeueReusableCellWithReuseIdentifier:@"WishWithoutImageCollectionViewCell" forIndexPath:indexPath];
		
		cell.containerView.layer.borderWidth = 1.0;
		cell.containerView.layer.borderColor = [wishesHandler.categories[wish.category][@"color"] CGColor];
		
		cell.iconView.image = [UIImage imageNamed:wish.category];
		
		cell.label.text = wish.label;
		cell.label.textColor = wishesHandler.categories[wish.category][@"color"];
		
		cell.deleteButton.alpha = 0.0;
		cell.completedOverlay.hidden = ![wish.completed boolValue];
		
		[WishesHandler addShadow:cell.containerView];
		
		return cell;
	}
	
}


#pragma mark - Collection View editing

- (void)displayDeleteButton:(UILongPressGestureRecognizer *)gestureRecognizer
{
	if (gestureRecognizer.state == UIGestureRecognizerStateBegan)
	{
		NSIndexPath *indexPath = [self.collectionView indexPathForItemAtPoint:[gestureRecognizer locationInView:self.collectionView]];
		
		WishCollectionViewCell *cell = ((WishCollectionViewCell *)[self.collectionView cellForItemAtIndexPath:indexPath]);
		[UIView animateWithDuration:0.2 animations:^{
			self.currentDeleteButton.alpha = 0.0;
			cell.deleteButton.alpha = 1.0;
		}];
		
		self.currentDeleteButton = cell.deleteButton;
		self.indexPathToDelete = indexPath;
		
		[cell.deleteButton addTarget:self action:@selector(deleteCell) forControlEvents:UIControlEventTouchUpInside];
	}
}

- (void)deleteCell
{
	[self.managedObjectContext deleteObject:[self.fetchedResultsController objectAtIndexPath:self.indexPathToDelete]];
	[appDelegate saveContext];
}


#pragma mark - Fetched results controller

- (NSFetchedResultsController *)fetchedResultsController
{
    if (_fetchedResultsController != nil) {
        return _fetchedResultsController;
    }

    NSFetchRequest *fetchRequest = [[NSFetchRequest alloc] init];
    // Edit the entity name as appropriate.
    NSEntityDescription *entity = [NSEntityDescription entityForName:wishesHandler.categories[wishesHandler.currentCategory][@"entity"] inManagedObjectContext:self.managedObjectContext];
    [fetchRequest setEntity:entity];

    // Set the batch size to a suitable number.
    [fetchRequest setFetchBatchSize:20];

    // Edit the sort key as appropriate.
    NSSortDescriptor *sortDescriptor1 = [[NSSortDescriptor alloc] initWithKey:@"category" ascending:YES];
    NSSortDescriptor *sortDescriptor2 = [[NSSortDescriptor alloc] initWithKey:@"rating" ascending:NO];
    NSArray *sortDescriptors = @[sortDescriptor1, sortDescriptor2];

    [fetchRequest setSortDescriptors:sortDescriptors];

    // Edit the section name key path and cache name if appropriate.
    // nil for section name key path means "no sections".
    NSFetchedResultsController *aFetchedResultsController = [[NSFetchedResultsController alloc] initWithFetchRequest:fetchRequest managedObjectContext:self.managedObjectContext sectionNameKeyPath:@"category" cacheName:nil];
    aFetchedResultsController.delegate = self;
    self.fetchedResultsController = aFetchedResultsController;

	NSError *error = nil;
	if (![self.fetchedResultsController performFetch:&error]) {
		// Replace this implementation with code to handle the error appropriately.
		// abort() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
	    NSLog(@"Unresolved error %@, %@", error, [error userInfo]);
	    abort();
	}
	
    return _fetchedResultsController;
}


- (void)performFetch
{
	NSError *error = nil;
	if (![self.fetchedResultsController performFetch:&error]) {
		// Replace this implementation with code to handle the error appropriately.
		// abort() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
	    NSLog(@"Unresolved error %@, %@", error, [error userInfo]);
	    abort();
	}
	
	[self.collectionView reloadData];
}

- (void)performFetchForCurrentState
{
	NSString *category = wishesHandler.currentCategory;
	
	[self.titleButton setTitle:[NSString stringWithFormat:@"%@  ▾", wishesHandler.categories[category][@"title"]] forState:UIControlStateNormal];
	[[UINavigationBar appearance] setTintColor:wishesHandler.categories[category][@"color"]];
	
	if (! ([category isEqualToString:@"All"] || [category isEqualToString:@"Biggest"]) )
		[self.floatingAddButton setImage:[UIImage imageNamed:[NSString stringWithFormat:@"AddButton%@", category]] forState:UIControlStateNormal];
	else
		[self.floatingAddButton setImage:[UIImage imageNamed:@"AddButton"] forState:UIControlStateNormal];
	
	NSString *entityName = wishesHandler.categories[category][@"entity"];
	
	// Set entity for Wish category
    NSEntityDescription *entity = [NSEntityDescription entityForName:entityName inManagedObjectContext:self.managedObjectContext];
    [self.fetchedResultsController.fetchRequest setEntity:entity];
	
	// Set predicate for current state
	[self.fetchedResultsController.fetchRequest setPredicate:wishesHandler.currentPredicate];
	
    [self performFetch];
}

- (void)performFetchForSearch:(NSString *)searchString
{
	if (![searchString isEqualToString:@""]) {
		// Set filter for search string
		NSPredicate *predicate = [NSPredicate predicateWithFormat:@"(label CONTAINS[c] %@ OR sublabel CONTAINS[c] %@ OR title CONTAINS[c] %@ OR desc CONTAINS[c] %@)", searchString, searchString, searchString, searchString];
		[self.fetchedResultsController.fetchRequest setPredicate:predicate];
		wishesHandler.currentPredicate = predicate;
	} else {
		[self.fetchedResultsController.fetchRequest setPredicate:nil];
		wishesHandler.currentPredicate = nil;
	}
    
    [self performFetch];
}

- (void)controllerDidChangeContent:(NSFetchedResultsController *)controller
{
	// In the simplest, most efficient, case, reload the collection view.
	[self.collectionView reloadData];
}


#pragma mark - Search bar

- (IBAction)showSearch:(id)sender
{
	[UIView animateWithDuration:0.2 animations:^{
		self.navigationItem.titleView.alpha = 0.0;
		[self.navigationItem setLeftBarButtonItems:nil animated:YES];
		[self.navigationItem setRightBarButtonItems:nil animated:YES];
		
	} completion:^(BOOL finished) {
		[self.navigationItem setTitleView: self.searchBar];
		self.navigationItem.titleView.alpha = 0.0;
		
		[UIView animateWithDuration:0.2 animations:^{
			self.navigationItem.titleView.alpha = 1.0;
		}];
		[self.searchBar becomeFirstResponder];
	}];
	
	if ([wishesHandler.categories[wishesHandler.currentCategory][@"title"] isEqualToString:@"Biggest"]) {
		wishesHandler.currentCategory = @"All";
		[self.titleButton setTitle:[NSString stringWithFormat:@"%@  ▾", wishesHandler.categories[wishesHandler.currentCategory][@"title"]] forState:UIControlStateNormal];
		[[UINavigationBar appearance] setTintColor:wishesHandler.categories[wishesHandler.currentCategory][@"color"]];
	}
}

- (void)hideSearch
{
	[self.searchBar resignFirstResponder];
	
	[UIView animateWithDuration:0.2 animations:^{
		self.navigationItem.titleView.alpha = 0.0;
		
	} completion:^(BOOL finished) {
		[self.navigationItem setTitleView: self.titleView];
		self.navigationItem.titleView.alpha = 0.0;
		
		[UIView animateWithDuration:0.2 animations:^{
			self.navigationItem.titleView.alpha = 1.0;
		}];
		[self.navigationItem setLeftBarButtonItems:self.leftBarButtonItems animated:YES];
		[self.navigationItem setRightBarButtonItems:self.rightBarButtonItems animated:YES];
	}];
}

- (void)searchBarTextDidBeginEditing:(UISearchBar *)searchBar
{
	[searchBar setShowsCancelButton:YES animated:YES];
}

- (void)searchBar:(UISearchBar *)searchBar textDidChange:(NSString *)searchText
{
	[self performFetchForSearch:searchText];
}

- (void)searchBarSearchButtonClicked:(UISearchBar *)searchBar
{
	[self.searchBar resignFirstResponder];
}

- (void)searchBarCancelButtonClicked:(UISearchBar *)searchBar
{
	searchBar.text = @"";
	[self performFetchForSearch:@""];
	[self hideSearch];
}

@end
