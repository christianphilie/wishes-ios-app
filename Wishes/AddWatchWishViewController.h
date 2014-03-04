//
//  AddWatchWishViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 04.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "WatchWish.h"

@interface AddWatchWishViewController : UITableViewController <UINavigationControllerDelegate, UIImagePickerControllerDelegate, UIActionSheetDelegate, UIAlertViewDelegate, UITextViewDelegate>

#pragma mark - Options

@property (strong, nonatomic) NSString *category;
@property (strong, nonatomic) NSString *mediaIdentifier;
@property (strong, nonatomic) NSString *iTunesStoreCountry;
@property (strong, nonatomic) NSMutableDictionary *iTunesResult;


#pragma mark - Wish attributes

@property (strong, nonatomic) WatchWish *wish;

@property (strong, nonatomic) NSString *label;
@property (strong, nonatomic) NSNumber *rating;
@property (strong, nonatomic) UIImage *image;


#pragma mark - IBOutlets

@property (weak, nonatomic) IBOutlet UIView *buttonsView;

@property (weak, nonatomic) IBOutlet UITextField *titleField;
@property (weak, nonatomic) IBOutlet UITextField *yearField;

@property (weak, nonatomic) IBOutlet UITextField *directorField;
@property (weak, nonatomic) IBOutlet UITextField *producerField;
@property (weak, nonatomic) IBOutlet UITextField *actorField;
@property (weak, nonatomic) IBOutlet UITextField *genreField;
@property (weak, nonatomic) IBOutlet UITextView *quoteView;

@property (weak, nonatomic) IBOutlet UITextField *recommendedField;


#pragma mark - IBActions

- (IBAction)labelEditChanged:(id)sender;
- (IBAction)labelEditEnded:(id)sender;
- (IBAction)starPressed:(id)sender;

- (IBAction)saveWish:(id)sender;
- (IBAction)cancel:(id)sender;

@property (strong, nonatomic) UIImagePickerController *imagePicker;
- (IBAction)requestImagePicker:(id)sender;
- (IBAction)pastePasteboardContent:(id)sender;
- (IBAction)requestArtworkLookup:(id)sender;

@end
