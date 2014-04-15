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
    
    _categories = @{
					@"All": @{@"title": @"Wishes", @"entity": @"Wish", @"color": [UIColor colorWithRed:0.227 green:0.227 blue:0.227 alpha:1.0]},
					
					@"Biggest": @{@"title": @"Biggest", @"entity": @"Wish", @"color": [UIColor colorWithRed:0.227 green:0.227 blue:0.227 alpha:1.0]},
					
					@"Achieve": @{@"title": @"Achieve", @"entity": @"AchieveWish", @"string": @"achieve this", @"color": [UIColor colorWithRed:1 green:0.831 blue:0.153 alpha:1.0]},
					
					@"Do": @{@"title": @"Do", @"entity": @"DoWish", @"string": @"do this", @"color": [UIColor colorWithRed:0.227 green:0.227 blue:0.227 alpha:1.0]},
					
					@"Eat": @{@"title": @"Eat", @"entity": @"EatWish", @"string": @"eat this", @"color": [UIColor colorWithRed:0.557 green:0.302 blue:0.91 alpha:1.0]},
					
					@"Learn": @{@"title": @"Learn", @"entity": @"LearnWish", @"string": @"learn this", @"color": [UIColor colorWithRed:0.855 green:0.282 blue:0.855 alpha:1.0]},
					
					@"Listen": @{@"title": @"Listen", @"entity": @"ListenWish", @"string": @"listen to this", @"color": [UIColor colorWithRed:1.0 green:0.259 blue:0.322 alpha:1.0]},
					
					@"Purchase": @{@"title": @"Purchase", @"entity": @"PurchaseWish", @"string": @"purchase this", @"color": [UIColor colorWithRed:0.337 green:0.859 blue:0.882 alpha:1.0]},
					
					@"Read": @{@"title": @"Read", @"entity": @"ReadWish", @"string": @"read this", @"color": [UIColor colorWithRed:1 green:0.478 blue:0.114 alpha:1.0]},
					
					@"Travel": @{@"title": @"Travel", @"entity": @"TravelWish", @"string": @"travel there", @"color": [UIColor colorWithRed:0.278 green:0.906 blue:0.263 alpha:1.0]},
					
					@"Watch": @{@"title": @"Watch", @"entity": @"WatchWish", @"string": @"watch this", @"color": [UIColor colorWithRed:0.11 green:0.62 blue:0.969 alpha:1.0]},
					};
	
    return _categories;
}


# pragma mark - Helper functions

+ (void)saveWish:(Wish *)wish edited:(BOOL)edited sender:(id)sender
{
	if (edited)
	{
		wish.dateLastModified = [NSDate date];
		[wish.managedObjectContext refreshObject:wish mergeChanges:YES];
	}
	else
	{
		[[sender presentingViewController] dismissViewControllerAnimated:YES completion:nil];
		
		if (![[NSUserDefaults standardUserDefaults] stringForKey:@"added_first_item"])
			[[NSUserDefaults standardUserDefaults] setValue:@"YES" forKey:@"added_first_item"];
	}
	
	[appDelegate saveContext];
}

+ (void)deleteWish:(Wish *)wish sender:(id)sender
{
	[wish.managedObjectContext deleteObject:wish];
	[appDelegate saveContext];
	
	[((UIViewController *)sender).navigationController popToRootViewControllerAnimated:YES];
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

+ (UIImage *)resizeImage:(UIImage *)imageToResize toMaxSize:(int)maxSize
{
	CGSize newSize;
	CGRect newRectangle;
	
	if (imageToResize.size.width > imageToResize.size.height)
	{
		int imgWidth = ((maxSize / imageToResize.size.height) * imageToResize.size.width);
		newSize = CGSizeMake(imgWidth *2, maxSize *2);
		newRectangle = CGRectMake(0, 0, imgWidth *2, maxSize *2);
	}
	else
	{
		int imgHeight = ((maxSize / imageToResize.size.width) * imageToResize.size.height);
		newSize = CGSizeMake(maxSize *2, imgHeight *2);
		newRectangle = CGRectMake(0, 0, maxSize *2, imgHeight *2);
	}	
	
	UIGraphicsBeginImageContext(newSize);
	[imageToResize drawInRect:newRectangle];
	UIImage *resizedImage = UIGraphicsGetImageFromCurrentImageContext();
	UIGraphicsEndImageContext();
	
	return resizedImage;
}

+ (void)addShadow:(UIView *)view
{
	view.layer.shadowOffset = CGSizeMake(0,0);
	view.layer.shadowRadius = 1.0;
	view.layer.shadowOpacity = 0.25;
	view.layer.shouldRasterize = YES;
	view.layer.rasterizationScale = 2.0;
}

+ (UIImage*)imageWithWhiteBorderFromImage:(UIImage*)image andBorderWidth:(NSInteger)width
{
    CGSize imageSize = [image size];
	
    UIGraphicsBeginImageContext(imageSize);
	
    CGRect rect = CGRectMake(0, 0, imageSize.width, imageSize.height);
    [image drawInRect:rect blendMode:kCGBlendModeNormal alpha:1.0];
	
    CGContextRef context = UIGraphicsGetCurrentContext();
	
    CGContextSetRGBStrokeColor(context, 1.0, 1.0, 1.0, 1.0);
	CGContextSetLineWidth(context, (float)width);
    CGContextStrokeRect(context, rect);
	
    UIImage *imageWithBorder =  UIGraphicsGetImageFromCurrentImageContext();
	
    UIGraphicsEndImageContext();
    
	return imageWithBorder;
}


@end
