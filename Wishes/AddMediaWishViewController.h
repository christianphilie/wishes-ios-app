//
//  AddMediaWishViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 19.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "AddWishViewController.h"

#import "MediaWish.h"

@interface AddMediaWishViewController : AddWishViewController

#pragma mark - Options

@property (strong, nonatomic) NSString *iTunesMediaIdentifier;
@property (strong, nonatomic) NSString *iTunesStoreCountry;
@property (strong, nonatomic) NSMutableDictionary *iTunesResult;


#pragma mark - Wish attributes

@property (strong, nonatomic) MediaWish *wish;

- (void)loadWishToEdit;


#pragma mark - IBOutlets

@property (weak, nonatomic) IBOutlet UITextField *genreField;
@property (weak, nonatomic) IBOutlet UILabel *quoteLabel;
@property (weak, nonatomic) IBOutlet UITextField *yearField;


@end
