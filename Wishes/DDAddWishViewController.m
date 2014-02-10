//
//  DDAddWishViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 09.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "DDAddWishViewController.h"
#import "DDAppDelegate.h"
#import "ListenWish.h"

@interface DDAddWishViewController ()

@end

@implementation DDAddWishViewController


- (void)viewDidLoad
{
    [super viewDidLoad];
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

- (IBAction)saveWish:(id)sender
{
	NSManagedObjectContext *context = [appDelegate managedObjectContext];

	// Create a new managed object of type ListenWish
	self.wish = [NSEntityDescription insertNewObjectForEntityForName:@"ListenWish" inManagedObjectContext:context];

	self.wish.artist = self.artistField.text;
	self.wish.album = self.albumField.text;
	self.wish.year = [NSNumber numberWithInteger:[self.yearField.text integerValue]];
	
	self.wish.title = [NSString stringWithFormat:@"%@ - %@", self.wish.artist, self.wish.album];
	self.wish.rating = [NSNumber numberWithFloat:self.ratingSlider.value];
	self.wish.recommendedBy = self.recommendedByField.text;
	
	NSError *error = nil;
	if ( ![self.wish.managedObjectContext save:&error] ) {
		//TODO: Replace this implementation with code to handle the error appropriately.
		// abort() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
		NSLog(@"Could not save to data store %@, %@", [error localizedDescription], [error userInfo]);
		abort();
	}
	[appDelegate saveContext];

	[self dismissViewControllerAnimated:YES completion:nil];
}

- (IBAction)cancel:(id)sender
{
	[self dismissViewControllerAnimated:YES completion:nil];
}

@end
