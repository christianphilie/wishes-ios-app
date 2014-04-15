//
//  WishesHandler.h
//  Wishes
//
//  Created by Christian Hoffmann on 19.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Wish.h"

@interface WishesHandler : NSObject

@property (strong, nonatomic) NSManagedObjectContext *managedObjectContext;
@property (strong, nonatomic) NSManagedObjectModel *managedObjectModel;

// Designated initializer
- (instancetype)initWithManagedObjectContext:(NSManagedObjectContext *)context managedObjectModel:(NSManagedObjectModel *)model;

//TODO: switch to enum everywhere to avoid too many NSString comparisons
enum {
	All = 0,
	Biggest = 1,
	Achieve = 2,
	Do = 3,
	Eat = 4,
	Learn = 5,
	Listen = 6,
	Purchase = 7,
	Read = 8,
	Travel = 9,
	Watch = 10
};
typedef NSUInteger Category;

@property (readonly, strong, nonatomic) NSDictionary *categories;
@property (strong, nonatomic) NSString *currentCategory;

@property (strong, nonatomic) NSPredicate *currentPredicate;


#pragma mark - Wish functions

+ (void)saveWish:(Wish *)wish edited:(BOOL)edited sender:(id)sender;
+ (void)deleteWish:(Wish *)wish sender:(id)sender;


#pragma mark - Helper functions

+ (NSURL *)iTunesArtworkURLFromLocation:(NSString *)location withSize:(int)size;
+ (void)downloadImageWithURL:(NSURL *)url completionBlock:(void (^)(BOOL succeeded, UIImage *image))completionBlock;
+ (UIImage *)resizeImage:(UIImage *)imageToResize toWidth:(int)imgWidth;
+ (void)addShadow:(UIView *)view;
+ (UIImage*)imageWithWhiteBorderFromImage:(UIImage*)image andBorderWidth:(NSInteger)width;

@end
