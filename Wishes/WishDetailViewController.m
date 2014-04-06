//
//  WishDetailViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 25.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "WishDetailViewController.h"
#import "AddWishViewController.h"

#import "WishDetailCell.h"
#import "WishImageCell.h"

#import "UIImage+StackBlur.h"

#import "Wish.h"
#import "ListenWish.h"
#import "WatchWish.h"
#import "ReadWish.h"
#import "AchieveWish.h"
#import "DoWish.h"
#import "LearnWish.h"
#import "EatWish.h"
#import "PurchaseWish.h"
#import "TravelWish.h"

@interface WishDetailViewController ()

@end

@implementation WishDetailViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
    // Do any additional setup after loading the view.

	self.navigationItem.title = self.wish.category;
		
	// create margin at TableView's bottom
	UIEdgeInsets tableInsets = self.tableView.contentInset;
	tableInsets = UIEdgeInsetsMake(tableInsets.top, tableInsets.left, tableInsets.bottom + self.tableView.rowHeight + self.toolbar.frame.size.height, tableInsets.right);
	self.tableView.contentInset = tableInsets;
}

- (void)viewWillAppear:(BOOL)animated
{
	[super viewWillAppear:animated];
	
	self.navigationController.navigationBar.tintColor = wishesHandler.categories[self.wish.category][@"color"];
	for (UIBarButtonItem *item in self.toolbar.items) {
		item.tintColor = wishesHandler.categories[self.wish.category][@"color"]; //TODO: something overwrites this
	}
	
	//TODO: make edited changes visible!
	self.image = [UIImage imageWithData:self.wish.image];
	
	// build blurred background
	UIView *blurredView = [[UIView alloc] init];
	
	CGRect contentFrame = self.tableView.frame;
	contentFrame.origin = CGPointMake(0.0, 0.0);
	
	UIView *whiteOverlay = [[UIView alloc] initWithFrame:contentFrame];
	[whiteOverlay setBackgroundColor:[UIColor colorWithWhite:1.0 alpha:0.5]];
	[blurredView addSubview:whiteOverlay];
	
	UIImageView *blurImageView = [[UIImageView alloc] initWithFrame:contentFrame];
	blurImageView.image = [self.image stackBlur:50.0];
	blurImageView.contentMode = UIViewContentModeScaleAspectFill;
	[blurredView insertSubview:blurImageView belowSubview:whiteOverlay];
	
	self.tableView.backgroundView = blurredView;
	
	[self.tableView reloadData];
//	[self.tableView beginUpdates];
//	[self.tableView endUpdates];

}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

- (NSArray *)parameters
{
	if (_parameters != nil) {
        return _parameters;
    }
	
	//TODO: use enum instead
	if ([self.wish.category isEqualToString:@"Listen"])
	{
		ListenWish *wish = (ListenWish *)self.wish;
		
		self.parameters = [NSMutableArray arrayWithArray:@[@[@"Artist", wish.artist] ,
														   @[@"Album", wish.album] ,
														   @[@"Track", wish.title] ,
														   @[@"Genre", wish.genre] ,
														   @[@"Year", [NSString stringWithFormat:@"%@", wish.year]] ,
														   @[@"Quote", wish.quote] ,
														   @[@"Recommended By", wish.recommendedBy] //TODO: move redundant fields out of if-blocks
														   ]];
	}
	else if ([self.wish.category isEqualToString:@"Watch"])
	{
		WatchWish *wish = (WatchWish *)self.wish;
		
		self.parameters = [NSMutableArray arrayWithArray:@[@[@"Title", wish.title] ,
														   @[@"Year", [NSString stringWithFormat:@"%@", wish.year]] ,
														   @[@"Director", wish.director] ,
														   @[@"Producer", wish.producer] ,
														   @[@"Actors", wish.actors] ,
														   @[@"Genre", wish.genre] ,
														   @[@"Quote", wish.quote] ,
														   @[@"Recommended By", wish.recommendedBy]
														   ]];
	}
	else if ([self.wish.category isEqualToString:@"Read"])
	{
		ReadWish *wish = (ReadWish *)self.wish;
		
		self.parameters = [NSMutableArray arrayWithArray:@[@[@"Author", wish.author] ,
														   @[@"Title", wish.title] ,
														   @[@"Year", [NSString stringWithFormat:@"%@", wish.year]] ,
														   @[@"Genre", wish.genre] ,
														   @[@"Quote", wish.quote] ,
														   @[@"Recommended By", wish.recommendedBy]
														   ]];
	}
	else if ([self.wish.category isEqualToString:@"Read"])
	{
		ReadWish *wish = (ReadWish *)self.wish;
		
		self.parameters = [NSMutableArray arrayWithArray:@[@[@"Author", wish.author] ,
														   @[@"Title", wish.title] ,
														   @[@"Year", [NSString stringWithFormat:@"%@", wish.year]] ,
														   @[@"Genre", wish.genre] ,
														   @[@"Quote", wish.quote] ,
														   @[@"Recommended By", wish.recommendedBy]
														   ]];
	}
	else if ([self.wish.category isEqualToString:@"Eat"])
	{
		EatWish *wish = (EatWish *)self.wish;
		
		self.parameters = [NSMutableArray arrayWithArray:@[@[@"Title", wish.label] , //TODO: why does this not work?
														   @[@"Cuisine", wish.genre] ,
														   @[@"Ingredients", wish.ingredients] ,
														   @[@"Recipe", wish.recipe] ,
														   @[@"Notes", wish.desc] ,
														   @[@"Recommended By", wish.recommendedBy]
														   ]];
	}
	else if ([self.wish.category isEqualToString:@"Purchase"])
	{
		PurchaseWish *wish = (PurchaseWish *)self.wish;
		
		self.parameters = [NSMutableArray arrayWithArray:@[@[@"Title", wish.label] ,
														   @[@"Manufacturer", wish.manufacturer] ,
														   @[@"Retailer", wish.retailer] ,
														   @[@"Description", wish.desc] ,
														   @[@"Recommended By", wish.recommendedBy]
														   ]];
	}
	else if ([self.wish.category isEqualToString:@"Travel"])
	{
		TravelWish *wish = (TravelWish *)self.wish;
		
		self.parameters = [NSMutableArray arrayWithArray:@[@[@"Title", wish.label] ,
														   @[@"Place", wish.place] ,
														   @[@"Point of Interest", wish.poi] ,
														   @[@"City", wish.city] ,
														   @[@"Region", wish.region] ,
														   @[@"State / Country", wish.stateOrCountry] ,
														   @[@"Continent", wish.continent] ,
														   @[@"Address", wish.address] ,
														   @[@"Description", wish.desc] ,
														   @[@"Recommended By", wish.recommendedBy]
														   ]];
	}
	
	// remove empty parameters
	NSMutableArray *discardedParameters = [[NSMutableArray alloc] init];
	for (NSArray *parameter in self.parameters) {
		if ([parameter[1] isEqualToString:@""])
			[discardedParameters addObject:parameter];
	}
	[self.parameters removeObjectsInArray:discardedParameters];
	
	return _parameters;
}


#pragma mark - Table View data source & delegate

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
	return 1 + [self.parameters count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
	if (indexPath.row == 0)
	{
		WishImageCell *cell = (WishImageCell *)[self.tableView dequeueReusableCellWithIdentifier:@"WishImageCell" forIndexPath:indexPath];
		
		cell.image.image = self.image;
		[cell.image.layer setShadowOffset:CGSizeMake(0, 0)];
		[cell.image.layer setShadowRadius:1.0];
		[cell.image.layer setShadowOpacity:0.25];
		
		cell.backgroundColor = [UIColor clearColor];
		return cell;
	}
	else
	{
		WishDetailCell *cell = (WishDetailCell *)[self.tableView dequeueReusableCellWithIdentifier:@"WishDetailCell" forIndexPath:indexPath];
		
		NSArray *parameter = self.parameters[indexPath.row - 1];
		
		cell.title.text = parameter[0];
		cell.label.text = parameter[1];
		
		// cell.title.textColor = wishesHandler.categories[self.wish.category][@"color"];
		
		cell.backgroundColor = [UIColor clearColor];
		return cell;
	}
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
	if (indexPath.row == 0)
		return 288.0;
	
	return self.tableView.rowHeight;
}

#pragma mark - IBActions

- (IBAction)edit:(id)sender
{	
	AddWishViewController *addWishViewController = [[UIStoryboard storyboardWithName:@"MainStoryboard" bundle:nil] instantiateViewControllerWithIdentifier:[NSString stringWithFormat:@"Add%@WishViewController", self.wish.category]];
	addWishViewController.wishToEdit = self.wish;
	[self.navigationController pushViewController:addWishViewController animated:YES];
}

- (IBAction)buyButtonPressed:(id)sender
{
	Wish *wish = self.wish;
	
	//TODO: Use affiliate link
	NSMutableString *location = [NSMutableString stringWithString:wish.link];
	[location replaceOccurrencesOfString:@"https"
							  withString:@"itms"
								 options:NSLiteralSearch
								   range:NSMakeRange(0, location.length)];
	[[UIApplication sharedApplication] openURL:[NSURL URLWithString:location]];
}


@end
