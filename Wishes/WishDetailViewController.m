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
	self.imageView.image = [UIImage imageWithData:self.wish.image];
	
	self.tableView.backgroundColor = [UIColor clearColor];
}

- (void)viewWillAppear:(BOOL)animated
{
	[super viewWillAppear:animated];
	
	self.navigationController.navigationBar.tintColor = wishesHandler.categories[self.wish.category][@"color"];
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
	WishDetailCell *cell = (WishDetailCell *)[self.tableView dequeueReusableCellWithIdentifier:@"WishDetailCell" forIndexPath:indexPath];
	
	if (indexPath.row == 0 || indexPath.row > [self.parameters count])
	{
		cell.label.text = cell.title.text = @"";
		cell.backgroundColor = [UIColor clearColor];
	}
	else
	{
		NSArray *parameter = self.parameters[indexPath.row - 1];
		
		cell.title.text = parameter[0];
		cell.label.text = parameter[1];
		
		cell.backgroundView = [[UIToolbar alloc] init];
	}
	
	return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
	if (indexPath.row == 0)
		return self.imageView.frame.size.height; //TODO: max value
	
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
