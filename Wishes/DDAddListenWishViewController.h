//
//  DDAddListenWishViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 23.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "ListenWish.h"

@interface DDAddListenWishViewController : UITableViewController <UINavigationControllerDelegate, UIImagePickerControllerDelegate, UIActionSheetDelegate, UIAlertViewDelegate>

@property (weak, nonatomic) NSString *category;

@property (weak, nonatomic) IBOutlet UILabel *label;
@property (weak, nonatomic) IBOutlet UITextField *artistField;
@property (weak, nonatomic) IBOutlet UITextField *albumField;
@property (weak, nonatomic) IBOutlet UITextField *trackField;

- (IBAction)labelEdited:(id)sender;
- (IBAction)starEntered:(id)sender;

@property (weak, nonatomic) IBOutlet UITextField *yearField;
@property (weak, nonatomic) IBOutlet UITextField *genreField;
@property (weak, nonatomic) IBOutlet UILabel *genreLabel;

@property (weak, nonatomic) IBOutlet UITextField *recommendedField;

@property (strong, nonatomic) ListenWish *wish;
@property (strong, nonatomic) NSNumber *rating;
@property (strong, nonatomic) UIImage *image;

- (IBAction)saveWish:(id)sender;
- (IBAction)cancel:(id)sender;

@property (strong, nonatomic) UIImagePickerController *imagePicker;
- (IBAction)requestImagePicker:(id)sender;
- (IBAction)requestPasteboardContent:(id)sender;
- (IBAction)requestImageSearch:(id)sender;

@end
