//
//  WishDetailViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 25.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "WishDetailViewController.h"
#import "AddWishViewController.h"

#import "WishImageCell.h"
#import "WishMapCell.h"
#import "WishAudioSampleCell.h"
#import "WishRatingCell.h"
#import "WishDetailCell.h"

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

@property (strong, nonatomic) NSMutableDictionary *availableMedia;
@property (strong, nonatomic) UIImageView *blurImageView;
@property (strong, nonatomic) NSNumber *tableViewFullHeight;

@end

@implementation WishDetailViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
    // Do any additional setup after loading the view.
	
	// create margin at TableView's bottom
	UIEdgeInsets tableInsets = self.tableView.contentInset;
	tableInsets = UIEdgeInsetsMake(tableInsets.top, tableInsets.left, tableInsets.bottom + self.tableView.rowHeight + self.toolbar.frame.size.height, tableInsets.right);
	self.tableView.contentInset = tableInsets;
	
	self.navigationController.navigationBar.tintColor = wishesHandler.categories[self.wish.category][@"color"];
	self.toolbar.tintColor = wishesHandler.categories[self.wish.category][@"color"];
	
	if ([self.wish.category isEqualToString:@"Listen"] || [self.wish.category isEqualToString:@"Watch"] || [self.wish.category isEqualToString:@"Read"])
		[self.linkButton setImage:[UIImage imageNamed:@"ButtonBuy"]];
	
	if ([self.wish.completed boolValue])
		[self.checkButton setImage:[UIImage imageNamed:@"ButtonUncheck"]];
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}


#pragma mark - Blurred scrolling background & Layout

- (void)viewWillAppear:(BOOL)animated
{
	[super viewWillAppear:animated];
	
	self.tableView.delegate = self;
	
	self.parameters = nil;
	self.availableMedia = nil;
	
	self.navigationItem.title = self.wish.label;
	self.image = [UIImage imageWithData:self.wish.image];
	
	[self.tableView reloadData];
	
	// build grey background
	self.tableView.backgroundColor = [UIColor colorWithWhite:0.0 alpha:0.2];
	
	if (self.wish.thumbnail)
	{
		if (!self.tableView.backgroundView)
		{
			// build blurred background
			UIView *blurredView = [[UIView alloc] init];
			
			CGRect contentFrame = self.tableView.frame;
			contentFrame = CGRectMake(contentFrame.origin.x, contentFrame.origin.y, contentFrame.size.width, [self.tableViewFullHeight floatValue] * 1.5);
			
			UIView *greyOverlay = [[UIView alloc] initWithFrame:contentFrame];
			[greyOverlay setBackgroundColor:[UIColor colorWithWhite:0.0 alpha:0.2]];
			[blurredView addSubview:greyOverlay];
			
			self.blurImageView = [[UIImageView alloc] initWithFrame:contentFrame];
			self.blurImageView.image = [[UIImage imageWithData:self.wish.thumbnail] stackBlur:12.5];
			self.blurImageView.contentMode = UIViewContentModeScaleAspectFill;
			[blurredView insertSubview:self.blurImageView belowSubview:greyOverlay];
			
			self.tableView.backgroundView = blurredView;
		}
		else
		{
			// just update the background image
			self.blurImageView.image = [[UIImage imageWithData:self.wish.thumbnail] stackBlur:12.5];
		}
		
	}
}

- (void)viewWillDisappear:(BOOL)animated
{
	[super viewWillDisappear:animated];
	
	self.tableView.delegate = nil; // to prevent crash when leaving view controller after having scrolled
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView
{
	float navigationBarHeight = self.navigationController.navigationBar.frame.size.height;
	float offset = scrollView.contentOffset.y + navigationBarHeight;
	float ratio = self.blurImageView.frame.size.height / [self.tableViewFullHeight floatValue];
	
	CGRect newFrame = self.blurImageView.frame;
	newFrame = CGRectMake(newFrame.origin.x,
						  (- navigationBarHeight - (offset) * ratio),
						  newFrame.size.width,
						  newFrame.size.height);
	self.blurImageView.frame = newFrame;
}

- (NSNumber *)tableViewFullHeight
{
	if (_tableViewFullHeight != nil) {
        return _tableViewFullHeight;
    }
	
	float height = 0.0;
	
	for (NSArray *parameter in self.parameters) {
		if ([parameter count] == 1)
			height += self.tableView.rowHeight / 2.0;
		else
		{
			NSString *text = parameter[1];
			
			CGSize constraint = CGSizeMake(175.0f, 10000.0f);
			
			NSMutableParagraphStyle *paragraphStyle = [[NSMutableParagraphStyle alloc] init];
			paragraphStyle.lineBreakMode = NSLineBreakByWordWrapping;
			
			CGRect textRec = [text boundingRectWithSize:constraint options:NSStringDrawingUsesLineFragmentOrigin attributes:@{NSFontAttributeName:[UIFont systemFontOfSize:16.0f], NSParagraphStyleAttributeName:paragraphStyle} context:nil];
			
			height += ceil(MAX(textRec.size.height, self.tableView.rowHeight));
		}
	}
	
	if (self.image)
		height += 370.0; //TODO: set for 4-inch screens
	
	height += 80.0;
	
	if ([[self.availableMedia objectForKey:@"location"] boolValue])
		height += 288.0;
	
	if ([[self.availableMedia objectForKey:@"audio"] boolValue])
		height += 80.0;
	
	
	self.tableViewFullHeight = [NSNumber numberWithFloat:height];
	
	return self.tableViewFullHeight;
}


#pragma mark - Table view data source & delegate

- (NSMutableDictionary *)availableMedia
{
	if (_availableMedia != nil) {
        return _availableMedia;
    }
	
	self.availableMedia = [[NSMutableDictionary alloc] initWithDictionary:@{@"image": [NSNumber numberWithBool:NO] , @"location": [NSNumber numberWithBool:NO] , @"audio": [NSNumber numberWithBool:NO]}]; // TODO: use enum instead
	if (self.image)
	{
		[self.availableMedia setObject:[NSNumber numberWithBool:YES] forKey:@"image"];
	}
	if ([self.wish.category isEqualToString:@"Travel"] && ((TravelWish *)self.wish).location)
	{
		[self.availableMedia setObject:[NSNumber numberWithBool:YES] forKey:@"location"];
	}
	else if ([self.wish.category isEqualToString:@"Listen"] && ((ListenWish *)self.wish).audio)
	{
		[self.availableMedia setObject:[NSNumber numberWithBool:YES] forKey:@"audio"];
	}
	
	return _availableMedia;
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
		
		self.parameters = [NSMutableArray arrayWithArray:@[@[@""] ,
														   @[@""] ,
														   @[@"Artist", wish.artist] ,
														   @[@"Album", wish.album] ,
														   @[@"Track", wish.title] ,
														   @[@""] ,
														   @[@"Genre", wish.genre] ,
														   @[@"Year", [NSString stringWithFormat:@"%@", wish.year]] ,
														   @[@"Quote", wish.quote] ,
														   @[@""] ,
														   @[@"Recommended By", wish.recommendedBy]
														   ]];
	}
	else if ([self.wish.category isEqualToString:@"Watch"])
	{
		WatchWish *wish = (WatchWish *)self.wish;
		
		self.parameters = [NSMutableArray arrayWithArray:@[@[@""] ,
														   @[@""] ,
														   @[@"Title", wish.title] ,
														   @[@"Year", [NSString stringWithFormat:@"%@", wish.year]] ,
														   @[@""] ,
														   @[@"Director", wish.director] ,
														   @[@"Producer", wish.producer] ,
														   @[@"Actors", wish.actors] ,
														   @[@""] ,
														   @[@"Genre", wish.genre] ,
														   @[@"Quote", wish.quote] ,
														   @[@""] ,
														   @[@"Recommended By", wish.recommendedBy]
														   ]];
	}
	else if ([self.wish.category isEqualToString:@"Read"])
	{
		ReadWish *wish = (ReadWish *)self.wish;
		
		self.parameters = [NSMutableArray arrayWithArray:@[@[@""] ,
														   @[@""] ,
														   @[@"Author", wish.author] ,
														   @[@"Title", wish.title] ,
														   @[@""] ,
														   @[@"Year", [NSString stringWithFormat:@"%@", wish.year]] ,
														   @[@"Genre", wish.genre] ,
														   @[@"Quote", wish.quote] ,
														   @[@""] ,
														   @[@"Recommended By", wish.recommendedBy]
														   ]];
	}
	else if ([self.wish.category isEqualToString:@"Achieve"])
	{
		AchieveWish *wish = (AchieveWish *)self.wish;
		
		self.parameters = [NSMutableArray arrayWithArray:@[@[@""] ,
														   @[@""] ,
														   @[@"Title", wish.label] ,
														   @[@""] ,
														   @[@"Category", wish.genre] ,
														   @[@"Notes", wish.notes] ,
														   @[@""] ,
														   @[@"Recommended By", wish.recommendedBy]
														   ]];
	}
	else if ([self.wish.category isEqualToString:@"Do"])
	{
		DoWish *wish = (DoWish *)self.wish;
		
		self.parameters = [NSMutableArray arrayWithArray:@[@[@""] ,
														   @[@""] ,
														   @[@"Title", wish.label] ,
														   @[@""] ,
														   @[@"Category", wish.genre] ,
														   @[@"Description", wish.desc] ,
														   @[@"Notes", wish.notes] ,
														   @[@""] ,
														   @[@"Recommended By", wish.recommendedBy]
														   ]];
	}
	else if ([self.wish.category isEqualToString:@"Learn"])
	{
		LearnWish *wish = (LearnWish *)self.wish;
		
		self.parameters = [NSMutableArray arrayWithArray:@[@[@""] ,
														   @[@""] ,
														   @[@"Title", wish.label] ,
														   @[@""] ,
														   @[@"Category", wish.genre] ,
														   @[@"Notes", wish.notes] ,
														   @[@""] ,
														   @[@"Recommended By", wish.recommendedBy]
														   ]];
	}
	else if ([self.wish.category isEqualToString:@"Eat"])
	{
		EatWish *wish = (EatWish *)self.wish;
		
		self.parameters = [NSMutableArray arrayWithArray:@[@[@""] ,
														   @[@""] ,
														   @[@"Title", wish.label] ,
														   @[@""] ,
														   @[@"Cuisine", wish.genre] ,
														   @[@""] ,
														   @[@"Ingredients", wish.ingredients] ,
														   @[@"Recipe", wish.recipe] ,
														   @[@"Notes", wish.desc] ,
														   @[@""] ,
														   @[@"Recommended By", wish.recommendedBy]
														   ]];
	}
	else if ([self.wish.category isEqualToString:@"Purchase"])
	{
		PurchaseWish *wish = (PurchaseWish *)self.wish;
		
		self.parameters = [NSMutableArray arrayWithArray:@[@[@""] ,
														   @[@""] ,
														   @[@"Title", wish.label] ,
														   @[@""] ,
														   @[@"Manufacturer", wish.manufacturer] ,
														   @[@"Retailer", wish.retailer] ,
														   @[@""] ,
														   @[@"Description", wish.desc] ,
														   @[@""] ,
														   @[@"Recommended By", wish.recommendedBy]
														   ]];
	}
	else if ([self.wish.category isEqualToString:@"Travel"])
	{
		TravelWish *wish = (TravelWish *)self.wish;
		
		self.parameters = [NSMutableArray arrayWithArray:@[@[@""] ,
														   @[@""] ,
														   @[@"Title", wish.label] ,
														   @[@"Place", wish.place] ,
														   @[@"Point of Interest", wish.poi] ,
														   @[@"City", wish.city] ,
														   @[@""] ,
														   @[@"Region", wish.region] ,
														   @[@"State / Country", wish.stateOrCountry] ,
														   @[@"Continent", wish.continent] ,
														   @[@""] ,
														   @[@"Address", wish.address] ,
														   @[@"Description", wish.desc] ,
														   @[@""] ,
														   @[@"Recommended By", wish.recommendedBy]
														   ]];
	}
	
	// remove empty parameters
	NSMutableArray *discardedParameters = [[NSMutableArray alloc] init];
	for (NSArray *parameter in self.parameters) {
		if ([parameter count] > 1 && [parameter[1] isEqualToString:@""])
			[discardedParameters addObject:parameter];
	}
	[self.parameters removeObjectsInArray:discardedParameters];
	
	//TODO: remove double seperators
	
	return _parameters;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
	return [self.availableMedia count] + [self.parameters count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
	if (indexPath.row == 0)
	{
		if (self.image) {
			WishImageCell *cell = (WishImageCell *)[self.tableView dequeueReusableCellWithIdentifier:@"WishImageCell" forIndexPath:indexPath];
			
			cell.image.image = [self imageWithWhiteBorderFromImage:self.image];
			[cell.image.layer setShadowOffset:CGSizeMake(0, 0)];
			[cell.image.layer setShadowRadius:1.0];
			[cell.image.layer setShadowOpacity:0.25];
			
			cell.seperator.backgroundColor = [wishesHandler.categories[self.wish.category][@"color"] colorWithAlphaComponent:0.5];
			
			cell.backgroundColor = [UIColor clearColor];
			return cell;
		}
		else {
			return [self emptyCellForIndexPath:indexPath];
		}
	}
	else if (indexPath.row == 1)
	{
		WishRatingCell *cell = (WishRatingCell *)[self.tableView dequeueReusableCellWithIdentifier:@"WishRatingCell" forIndexPath:indexPath];
		
		cell.wish = self.wish;
		
		for (int i = 1; i <= [self.wish.rating intValue]; i++) {
			UIButton *button = (UIButton *)[cell.ratingView viewWithTag:i];
			[button setImage:[UIImage imageNamed:[NSString stringWithFormat:@"Star%@", self.wish.category]] forState:UIControlStateNormal];
			if (i == 6) {
				[button setImage:[UIImage imageNamed:[NSString stringWithFormat:@"Star%@Big", self.wish.category]] forState:UIControlStateNormal];
			}
		}
		for (int i = [self.wish.rating intValue] + 1; i <= 6; i++) {
			UIButton *button = (UIButton *)[cell.ratingView viewWithTag:i];
			[button setImage:[UIImage imageNamed:@"DotWhite"] forState:UIControlStateNormal];
			if (i == 6) {
				[button setImage:[UIImage imageNamed:@"DotWhiteBig"] forState:UIControlStateNormal];
			}
		}
		
		cell.seperator.backgroundColor = [wishesHandler.categories[self.wish.category][@"color"] colorWithAlphaComponent:0.5];
		
		cell.backgroundColor = [UIColor clearColor];
		return cell;
	}
	else if (indexPath.row == 2)
	{
		if ([[self.availableMedia objectForKey:@"location"] boolValue])
		{
			WishMapCell *cell = (WishMapCell *)[self.tableView dequeueReusableCellWithIdentifier:@"WishMapCell" forIndexPath:indexPath];
			
			TravelWish *travelWish = (TravelWish *)self.wish;
			double latitude = [((NSNumber *)(((NSDictionary *)travelWish.location)[@"latitude"])) doubleValue];
			double longitude = [((NSNumber *)(((NSDictionary *)travelWish.location)[@"longitude"])) doubleValue];
			cell.pointAnnotation = [[MKPointAnnotation alloc] init];
			cell.pointAnnotation.coordinate = CLLocationCoordinate2DMake(latitude, longitude);
			
			[cell.mapView addAnnotation:cell.pointAnnotation];
			
			cell.mapView.layer.borderColor = [[UIColor whiteColor] CGColor];
			cell.mapView.layer.borderWidth = 1.0;
			
			cell.seperator.backgroundColor = [wishesHandler.categories[self.wish.category][@"color"] colorWithAlphaComponent:0.5];
			
			cell.backgroundColor = [UIColor clearColor];
			return cell;
		}
		else {
			return [self emptyCellForIndexPath:indexPath];
		}
	}
	else if (indexPath.row == 3)
	{
		if ([[self.availableMedia objectForKey:@"audio"] boolValue])
		{
			WishAudioSampleCell *cell = (WishAudioSampleCell *)[self.tableView dequeueReusableCellWithIdentifier:@"WishAudioSampleCell" forIndexPath:indexPath];
			cell.wish = (ListenWish *)self.wish;
			
			cell.seperator.backgroundColor = [wishesHandler.categories[self.wish.category][@"color"] colorWithAlphaComponent:0.5];
			
			cell.backgroundColor = [UIColor clearColor];
			return cell;
		}
		else {
			return [self emptyCellForIndexPath:indexPath];
		}
	}
	else
	{
		WishDetailCell *cell = (WishDetailCell *)[self.tableView dequeueReusableCellWithIdentifier:@"WishDetailCell" forIndexPath:indexPath];
		
		NSArray *parameter = self.parameters[indexPath.row - [self.availableMedia count]];
		
		if ([parameter count] > 1) {
			cell.title.text = parameter[0];
			cell.label.text = parameter[1];
		} else {
			cell.title.text = @"";
			cell.label.text = @"";
		}
		
		cell.backgroundColor = [UIColor clearColor];
		return cell;
	}
}

- (UITableViewCell *)emptyCellForIndexPath:(NSIndexPath *)indexPath
{
	WishDetailCell *cell = (WishDetailCell *)[self.tableView dequeueReusableCellWithIdentifier:@"WishDetailCell" forIndexPath:indexPath];
	cell.title.text = @"";
	cell.label.text = @"";
	cell.backgroundColor = [UIColor clearColor];
	return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
	if (indexPath.row == 0) // ImageCell
	{
		if (self.image)
			return 370.0; //TODO: set for 4-inch screens
		else
			return self.tableView.rowHeight;
	}
	else if (indexPath.row == 1) // RatingCell
	{
		return 80.0;
	}
	else if (indexPath.row == 2) // MapCell
	{
		if ([[self.availableMedia objectForKey:@"location"] boolValue])
			return 288.0;
		else
			return 0.0;
	}
	else if (indexPath.row == 3) // AudioSampleCell
	{
		if ([[self.availableMedia objectForKey:@"audio"] boolValue])
			return 80.0;
		else
			return 0.0;
	}
	else if ([self.parameters[indexPath.row - [self.availableMedia count]] count] == 1) // seperator DetailCell
	{
		return self.tableView.rowHeight / 2.0;
	}
	else // DetailCell with custom height based on content
	{
		NSString *text = self.parameters[indexPath.row - [self.availableMedia count]][1];
		
		CGSize constraint = CGSizeMake(175.0f, 10000.0f);
		
		NSMutableParagraphStyle *paragraphStyle = [[NSMutableParagraphStyle alloc] init];
		paragraphStyle.lineBreakMode = NSLineBreakByWordWrapping;
		
		CGRect textRec = [text boundingRectWithSize:constraint options:NSStringDrawingUsesLineFragmentOrigin attributes:@{NSFontAttributeName:[UIFont systemFontOfSize:16.0f], NSParagraphStyleAttributeName:paragraphStyle} context:nil];
		
		return ceil(MAX(textRec.size.height, self.tableView.rowHeight));
	}
		
}


#pragma mark - Editing

- (IBAction)edit:(id)sender
{	
	AddWishViewController *addWishViewController = [[UIStoryboard storyboardWithName:@"MainStoryboard" bundle:nil] instantiateViewControllerWithIdentifier:[NSString stringWithFormat:@"Add%@WishViewController", self.wish.category]];
	addWishViewController.wishToEdit = self.wish;
	[self.navigationController pushViewController:addWishViewController animated:YES];
}


#pragma mark - Toolbar Actions

- (IBAction)deletePressed:(id)sender
{
	UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Delete Wish" message:@"Do you want to delete this wish? This cannot be undone!" delegate:self cancelButtonTitle:@"Cancel" otherButtonTitles:@"Delete", nil];
	[alert show];
}

- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex
{
	if (buttonIndex == 1) {
		[self deleteWish];
	}
}

- (void)deleteWish
{
	[WishesHandler deleteWish:self.wish sender:self];
}

- (IBAction)actionPressed:(id)sender
{
	NSString *shareString = [NSString stringWithFormat:@"I wish to %@: %@ (http://wishesapp.net)", wishesHandler.categories[self.wish.category][@"string"], self.wish.label];
	
	UIActivityViewController *activityViewController = [[UIActivityViewController alloc] initWithActivityItems:@[shareString, self.image] applicationActivities:nil];
	[activityViewController setExcludedActivityTypes:@[UIActivityTypeAssignToContact, UIActivityTypePostToFlickr, UIActivityTypeAddToReadingList]];
	[self presentViewController:activityViewController animated:YES completion:nil];
}


- (IBAction)linkPressed:(id)sender
{
	NSMutableString *link = [NSMutableString stringWithString:self.wish.link];
	
	if ([self.wish.category isEqualToString:@"Listen"] || [self.wish.category isEqualToString:@"Watch"] || [self.wish.category isEqualToString:@"Read"])
	{
		//TODO: Use affiliate link
		[link replaceOccurrencesOfString:@"https"
							  withString:@"itms"
								 options:NSLiteralSearch
								   range:NSMakeRange(0, link.length)];
	}
	
	[[UIApplication sharedApplication] openURL:[NSURL URLWithString:link]];
}

- (IBAction)checkPressed:(id)sender
{
	if (![self.wish.completed boolValue])
	{
		self.wish.completed = [NSNumber numberWithBool:YES];
		[self.navigationController popToRootViewControllerAnimated:YES];
	}
	else
	{
		self.wish.completed = [NSNumber numberWithBool:NO];
		[self.checkButton setImage:[UIImage imageNamed:@"ButtonCheck"]];
	}
	
	[appDelegate saveContext];
	
}


#pragma mark - Helper functions

- (UIImage*)imageWithWhiteBorderFromImage:(UIImage*)source
{
    CGSize size = [source size];
	
    UIGraphicsBeginImageContext(size);
    CGRect rect = CGRectMake(0, 0, size.width, size.height);
    [source drawInRect:rect blendMode:kCGBlendModeNormal alpha:1.0];
	
    CGContextRef context = UIGraphicsGetCurrentContext();
    CGContextSetRGBStrokeColor(context,(255/255.f),(255/255.f),(255/255.f), 1.0);
	CGContextSetLineWidth(context, 4.0);
    CGContextStrokeRect(context, rect);
    UIImage *img =  UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return img;
}

@end
