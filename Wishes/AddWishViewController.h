//
//  AddWishViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 19.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>

#import "Wish.h"

@interface AddWishViewController : UITableViewController <UINavigationControllerDelegate, UIImagePickerControllerDelegate, UIActionSheetDelegate, UIAlertViewDelegate, UITextViewDelegate, UITextFieldDelegate> {
	
	#pragma mark - Helper variables
	
	float imgWidth, imageRepresentationQuality, thumbnailRepresentationQuality;
	BOOL imageInserted, detailsShown, buttonsViewShown, saveWithoutLabel, allowImageEditing, editing, imageChanged;
}

#pragma mark - Options

@property (strong, nonatomic) NSString *category;


#pragma mark - Wish attributes

@property (strong, nonatomic) Wish *wish, *wishToEdit;
@property (strong, nonatomic) UIColor *color;

@property (strong, nonatomic) NSString *label;
@property (strong, nonatomic) NSNumber *rating;
@property (strong, nonatomic) UIImageView *imageView;
@property (strong, nonatomic) UIImage *image;

@property (strong, nonatomic) NSMutableDictionary *selectedResult;
@property (strong, nonatomic) UIImage *selectedResultImage;


#pragma mark - IBOutlets

@property (weak, nonatomic) IBOutlet UITextField *mainField;

@property (weak, nonatomic) IBOutlet UIView *mediaContentView;
@property (weak, nonatomic) IBOutlet UIView *buttonsView;

@property (weak, nonatomic) IBOutlet UITextField *recommendedField;

@property (strong, nonatomic) IBOutletCollection(UILabel) NSArray *fieldLabels;


#pragma mark - Editing

- (void)loadWishToEdit;

- (IBAction)starPressed:(id)sender;
@property (weak, nonatomic) IBOutlet UIView *ratingView;

- (void)insertImage:(UIImage *)pickedImage animated:(BOOL)animated;
//- (void)toggleButtonsView;

- (void)showDetails;


#pragma mark - Saving Wish

- (IBAction)savePressed:(id)sender;
- (void)prepareWishForSave;
- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex;


#pragma mark - Image Picker

@property (strong, nonatomic) UIImagePickerController *imagePicker;
- (IBAction)requestImagePicker:(id)sender;
- (void)willPresentActionSheet:(UIActionSheet *)actionSheet;
- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex;
- (void)presentImagePickerWithSourceType:(NSInteger)sourceType;
- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary *)info;


#pragma mark - Get Pasteboard Content

- (IBAction)pastePasteboardContent:(id)sender;


#pragma mark - API Search

- (void)fillFieldsWithSelectedResultData;


@end
