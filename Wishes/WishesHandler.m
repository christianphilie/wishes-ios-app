//
//  WishesHandler.m
//  Wishes
//
//  Created by Christian Hoffmann on 19.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "WishesHandler.h"

@implementation WishesHandler

@synthesize categories = _categories;

- (instancetype)initWithManagedObjectContext:(NSManagedObjectContext *)context managedObjectModel:(NSManagedObjectModel *)model
{
	if (self = [super init])
	{
		self.managedObjectContext = context;
		self.managedObjectModel = model;
    }
    return self;
}


#pragma mark - Category functions

- (NSDictionary *)categories
{
    if (_categories != nil) {
        return _categories;
    }
    
    _categories = @{@"All": @{@"title": @"Wishes", @"entity": @"Wish", @"color": [UIColor colorWithRed:0.227 green:0.227 blue:0.227 alpha:1.0]},
					@"Biggest": @{@"title": @"Biggest", @"entity": @"Biggest", @"color": [UIColor colorWithRed:0.227 green:0.227 blue:0.227 alpha:1.0]},
					@"Achieve": @{@"title": @"Achieve", @"entity": @"AchieveWish", @"color": [UIColor colorWithRed:1 green:0.831 blue:0.153 alpha:1.0]},
					@"Do": @{@"title": @"Do", @"entity": @"DoWish", @"color": [UIColor colorWithRed:0.227 green:0.227 blue:0.227 alpha:1.0]},
					@"Eat": @{@"title": @"Eat", @"entity": @"EatWish", @"color": [UIColor colorWithRed:0.557 green:0.302 blue:0.91 alpha:1.0]},
					@"Learn": @{@"title": @"Learn", @"entity": @"LearnWish", @"color": [UIColor colorWithRed:0.855 green:0.282 blue:0.855 alpha:1.0]},
					@"Listen": @{@"title": @"Listen", @"entity": @"ListenWish", @"color": [UIColor colorWithRed:1.0 green:0.259 blue:0.322 alpha:1.0]},
					@"Purchase": @{@"title": @"Purchase", @"entity": @"PurchaseWish", @"color": [UIColor colorWithRed:0.337 green:0.859 blue:0.882 alpha:1.0]},
					@"Read": @{@"title": @"Read", @"entity": @"ReadWish", @"color": [UIColor colorWithRed:1 green:0.478 blue:0.114 alpha:1.0]},
					@"Travel": @{@"title": @"Travel", @"entity": @"TravelWish", @"color": [UIColor colorWithRed:0.278 green:0.906 blue:0.263 alpha:1.0]},
					@"Watch": @{@"title": @"Watch", @"entity": @"WatchWish", @"color": [UIColor colorWithRed:0.11 green:0.62 blue:0.969 alpha:1.0]},
					};
	
    return _categories;
}

- (NSString *)stringForCategory:(Category)category
{
	switch (category) {
	} //TODO:...
	return @"";
}


# pragma mark - Helper functions

+ (void)saveWish:(Wish *)wish edited:(BOOL)edited sender:(id)sender
{
	if (edited)
	{
		[wish.managedObjectContext refreshObject:wish mergeChanges:YES];
		[appDelegate saveContext];
	}
	else
	{
		NSError *error = nil;
		if ( ![wish.managedObjectContext save:&error] ) {
			NSLog(@"Could not save to data store %@, %@", [error localizedDescription], [error userInfo]);
			abort();
		}
		[appDelegate saveContext];
		
		[[sender presentingViewController] dismissViewControllerAnimated:YES completion:nil];
	}
	
	
}

+ (NSURL *)iTunesArtworkURLFromLocation:(NSString *)location withSize:(int)size
{
	NSMutableString *artworkLocation = [NSMutableString stringWithString:location];
	[artworkLocation replaceOccurrencesOfString:@"100x100" withString:[NSString stringWithFormat:@"%dx%d", size, size] options:NSLiteralSearch range:NSMakeRange(0, [artworkLocation length])];
	return [NSURL URLWithString:artworkLocation];
}

+ (void)downloadImageWithURL:(NSURL *)url completionBlock:(void (^)(BOOL succeeded, UIImage *image))completionBlock
{
    NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:url];
	[NSURLConnection sendAsynchronousRequest:request queue:[NSOperationQueue mainQueue] completionHandler:^(NSURLResponse *response, NSData *data, NSError *error) {
		if ( !error ) {
			UIImage *image = [[UIImage alloc] initWithData:data];
			completionBlock(YES,image);
		} else {
			completionBlock(NO,nil);
		}
	}];
}

+ (UIImage *)resizeImage:(UIImage *)imageToResize toWidth:(int)imgWidth
{
	int imgHeight = ((imgWidth / imageToResize.size.width) * imageToResize.size.height);
	CGSize newSize = CGSizeMake(imgWidth *2, imgHeight *2);
	CGRect newRectangle = CGRectMake(0, 0, imgWidth *2, imgHeight *2);
	
	UIGraphicsBeginImageContext(newSize);
	[imageToResize drawInRect:newRectangle];
	UIImage *resizedImage = UIGraphicsGetImageFromCurrentImageContext();
	UIGraphicsEndImageContext();
	
	return resizedImage;
}


@end
