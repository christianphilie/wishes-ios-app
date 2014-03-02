//
//  DDAddListenWishViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 23.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "ListenWish.h"

@interface DDAddListenWishViewController : UITableViewController <UINavigationControllerDelegate, UIImagePickerControllerDelegate, UIActionSheetDelegate, UIAlertViewDelegate, UITextViewDelegate>

@property (strong, nonatomic) NSString *category;
@property (strong, nonatomic) NSString *mediaIdentifier;
@property (strong, nonatomic) NSString *iTunesStoreCountry;
@property (strong, nonatomic) NSMutableDictionary *iTunesResult;

@property (weak, nonatomic) IBOutlet UILabel *label;
@property (weak, nonatomic) IBOutlet UITextField *artistField;
@property (weak, nonatomic) IBOutlet UITextField *albumField;
@property (weak, nonatomic) IBOutlet UITextField *trackField;

- (IBAction)labelEditChanged:(id)sender;
- (IBAction)labelEditEnded:(id)sender;
- (IBAction)starPressed:(id)sender;

@property (weak, nonatomic) IBOutlet UITextField *yearField;
@property (weak, nonatomic) IBOutlet UITextField *genreField;
@property (weak, nonatomic) IBOutlet UITextView *quoteView;

@property (weak, nonatomic) IBOutlet UITextField *recommendedField;

@property (strong, nonatomic) ListenWish *wish;
@property (strong, nonatomic) NSNumber *rating;
@property (strong, nonatomic) UIImage *image;

- (IBAction)saveWish:(id)sender;
- (IBAction)cancel:(id)sender;

@property (strong, nonatomic) UIImagePickerController *imagePicker;
- (IBAction)requestImagePicker:(id)sender;
- (IBAction)requestPasteboardContent:(id)sender;

@end
