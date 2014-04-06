//
//  WishesTableViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 08.02.14.
//  Copyright (c) 2014 Dave Durden Development. All rights reserved.
//

#import "WishesTableViewController.h"

#import "WishDetailViewController.h"
#import "SelectListViewController.h"

#import "WishesTableViewCell.h"
#import "DTCustomColoredAccessory.h"

#import "Wish.h"

@interface WishesTableViewController () {
	
	float floatingButtonYPosition;
}

@end

@implementation WishesTableViewController

@synthesize managedObjectContext;

@synthesize titleButton;
@synthesize leftBarButtonItems, rightBarButtonItems;
@synthesize titleView;
@synthesize floatingAddButton;


- (void)viewDidLoad
{
    [super viewDidLoad];

    // Uncomment the following line to preserve selection between presentations.
    // self.clearsSelectionOnViewWillAppear = NO;
 
    // Uncomment the following line to display an Edit button in the navigation bar for this view controller.
    // self.navigationItem.rightBarButtonItem = self.editButtonItem;
	
	self.managedObjectContext = appDelegate.managedObjectContext;

	// Add title button
	self.titleButton = [UIButton buttonWithType:UIButtonTypeRoundedRect];
	[self.titleButton addTarget:self action:@selector(showSelectListViewController) forControlEvents:UIControlEventTouchUpInside];
	[self.titleButton setTitle:[NSString stringWithFormat:@"%@  ▾", wishesHandler.categories[wishesHandler.currentCategory][@"title"]] forState:UIControlStateNormal];
	self.titleButton.titleLabel.font = [UIFont boldSystemFontOfSize:[UIFont labelFontSize]];
	self.titleButton.frame = CGRectMake(0, 0, 120, 40);
	self.navigationItem.titleView = self.titleButton;
	
	// Add floating button
	self.floatingAddButton = [UIButton buttonWithType:UIButtonTypeCustom];
	floatingButtonYPosition = [UIScreen mainScreen].bounds.size.height - 80.0;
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
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

- (void)viewWillAppear:(BOOL)animated
{
	[super viewWillAppear:animated];
	[self.tableView reloadData];
	
	[self performFetchForCurrentState];
	
	[self.navigationController setToolbarHidden:YES animated:NO];
	
	self.navigationController.navigationBar.tintColor = wishesHandler.categories[wishesHandler.currentCategory][@"color"];
}


#pragma mark - Navigation

// In a story board-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
	[self.tableView setEditing:NO animated:YES];
	[self.searchBar resignFirstResponder];

    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.

	if ([segue.destinationViewController isKindOfClass:[WishDetailViewController class]]) {
		NSIndexPath *selectedIndexPath = [self.tableView indexPathForSelectedRow];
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


#pragma mark - Table View data source & delegate

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    // Return the number of sections.
	return [[self.fetchedResultsController sections] count];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    // Return the number of rows in the section.
	id <NSFetchedResultsSectionInfo> sectionInfo = [self.fetchedResultsController sections][section];
	return [sectionInfo numberOfObjects];
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section
{
	id <NSFetchedResultsSectionInfo> sectionInfo = [self.fetchedResultsController sections][section];
	return sectionInfo.name;
}

- (void)tableView:(UITableView *)tableView willDisplayHeaderView:(UIView *)view forSection:(NSInteger)section
{
	UITableViewHeaderFooterView *header = (UITableViewHeaderFooterView *)view;
	id <NSFetchedResultsSectionInfo> sectionInfo = [self.fetchedResultsController sections][section];
    
	// Text Color
    header.textLabel.textColor = wishesHandler.categories[sectionInfo.name][@"color"];

    // Background color
    // header.contentView.backgroundColor = wishesHandler.categories[sectionInfo.name][@"color"];

	[self.view bringSubviewToFront:self.floatingAddButton];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
	WishesTableViewCell *cell = [self.tableView dequeueReusableCellWithIdentifier:@"WishTableViewCell" forIndexPath:indexPath];
	[self configureCell:cell atIndexPath:indexPath];
	return cell;
}

- (void)configureCell:(UITableViewCell *)cell atIndexPath:(NSIndexPath *)indexPath
{
	Wish *wish = [self.fetchedResultsController objectAtIndexPath:indexPath];
	
	((WishesTableViewCell *)cell).titleLabel.text = wish.label;
	//TODO: fill subLabel
	
	UIView *view;
	
	if (wish.thumbnail) {
		((WishesTableViewCell *)cell).altView.hidden = YES;
		view = ((WishesTableViewCell *)cell).cellImageView;
		
		((WishesTableViewCell *)cell).cellImageView.image = [UIImage imageWithData:wish.thumbnail];
	}
	else
	{
		((WishesTableViewCell *)cell).imageView.hidden = YES;
		view = ((WishesTableViewCell *)cell).altView;
		
		((WishesTableViewCell *)cell).altView.backgroundColor = wishesHandler.categories[wish.category][@"color"]; // acting as border
		((WishesTableViewCell *)cell).altImageView.image = [UIImage imageNamed:wish.category];
	}
	
	[view.layer setShadowOffset:CGSizeMake(0, 0)];
	[view.layer setShadowRadius:1.0];
	[view.layer setShadowOpacity:0.25];
	
	
	id <NSFetchedResultsSectionInfo> sectionInfo = [self.fetchedResultsController sections][indexPath.section];
	UIColor *accessoryColor = [wishesHandler.categories[sectionInfo.name][@"color"] colorWithAlphaComponent:0.85];
	DTCustomColoredAccessory *accessory = [DTCustomColoredAccessory accessoryWithColor:accessoryColor];
	cell.accessoryView = accessory;
}


#pragma mark - Table View layout

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
	return self.tableView.rowHeight;
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView
{
	CGRect tableBounds = self.tableView.bounds;
    CGRect floatingAddButtonFrame = self.floatingAddButton.frame;
    floatingAddButtonFrame.origin.y = floatingButtonYPosition + tableBounds.origin.y;
    self.floatingAddButton.frame = floatingAddButtonFrame;
	[self.view bringSubviewToFront:self.floatingAddButton];
}

#pragma mark - Table View editing

// Override to support conditional editing of the table view.
- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    // Return NO if you do not want the specified item to be editable.
    return YES;
}


// Override to support editing the table view.
- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (editingStyle == UITableViewCellEditingStyleDelete) {
        NSManagedObjectContext *context = [self.fetchedResultsController managedObjectContext];
        [context deleteObject:[self.fetchedResultsController objectAtIndexPath:indexPath]];
        
        NSError *error = nil;
        if (![context save:&error]) {
			// Replace this implementation with code to handle the error appropriately.
			// abort() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
            NSLog(@"Unresolved error %@, %@", error, [error userInfo]);
            abort();
        }
    }
}


// Override to support conditional rearranging of the table view.
- (BOOL)tableView:(UITableView *)tableView canMoveRowAtIndexPath:(NSIndexPath *)indexPath
{
    // Return NO if you do not want the item to be re-orderable.
    return NO;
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
	
	[self.tableView reloadData];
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

/*
- (void)controllerWillChangeContent:(NSFetchedResultsController *)controller
{
    [self.tableView beginUpdates];
}

- (void)controller:(NSFetchedResultsController *)controller didChangeSection:(id <NSFetchedResultsSectionInfo>)sectionInfo
           atIndex:(NSUInteger)sectionIndex forChangeType:(NSFetchedResultsChangeType)type
{
    switch(type) {
        case NSFetchedResultsChangeInsert:
            [self.tableView insertSections:[NSIndexSet indexSetWithIndex:sectionIndex] withRowAnimation:UITableViewRowAnimationFade];
            break;
            
        case NSFetchedResultsChangeDelete:
            [self.tableView deleteSections:[NSIndexSet indexSetWithIndex:sectionIndex] withRowAnimation:UITableViewRowAnimationFade];
            break;
    }
}

- (void)controller:(NSFetchedResultsController *)controller didChangeObject:(id)anObject
       atIndexPath:(NSIndexPath *)indexPath forChangeType:(NSFetchedResultsChangeType)type
      newIndexPath:(NSIndexPath *)newIndexPath
{
    UITableView *tableView = self.tableView;
    
    switch(type) {
        case NSFetchedResultsChangeInsert:
            [tableView insertRowsAtIndexPaths:@[newIndexPath] withRowAnimation:UITableViewRowAnimationFade];
            break;
            
        case NSFetchedResultsChangeDelete:
            [tableView deleteRowsAtIndexPaths:@[indexPath] withRowAnimation:UITableViewRowAnimationFade];
            break;
            
        case NSFetchedResultsChangeUpdate:
            [self configureCell:[tableView cellForRowAtIndexPath:indexPath] atIndexPath:indexPath];
            break;
            
        case NSFetchedResultsChangeMove:
            [tableView deleteRowsAtIndexPaths:@[indexPath] withRowAnimation:UITableViewRowAnimationFade];
            [tableView insertRowsAtIndexPaths:@[newIndexPath] withRowAnimation:UITableViewRowAnimationFade];
            break;
    }
}

- (void)controllerDidChangeContent:(NSFetchedResultsController *)controller
{
    [self.tableView endUpdates];
	
}
*/

// Implementing the above methods to update the table view in response to individual changes may have performance implications if a large number of changes are made simultaneously. If this proves to be an issue, you can instead just implement controllerDidChangeContent: which notifies the delegate that all section and object changes have been processed.
 
- (void)controllerDidChangeContent:(NSFetchedResultsController *)controller
{
	// In the simplest, most efficient, case, reload the table view.
	[self.tableView reloadData];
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
