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

@interface AddMediaWishViewController : AddWishViewController {
	
#pragma mark - Helper variables
	
	float imgWidth, imgHeight, JPEGRepresentationQuality;
	BOOL imageInserted, buttonsViewShown, saveWithoutLabel, allowImageEditing;

	UIColor *placeholderColor;
}

#pragma mark - Options

@property (strong, nonatomic) NSString *category;
@property (strong, nonatomic) NSString *iTunesMediaIdentifier;
@property (strong, nonatomic) NSString *iTunesStoreCountry;
@property (strong, nonatomic) NSMutableDictionary *iTunesResult;


#pragma mark - Wish attributes

@property (strong, nonatomic) MediaWish *wish;

@property (strong, nonatomic) NSString *label;
@property (strong, nonatomic) NSNumber *rating;
@property (strong, nonatomic) UIImage *image;


#pragma mark - IBOutlets

@property (weak, nonatomic) IBOutlet UIView *mediaContentView;
@property (weak, nonatomic) IBOutlet UIView *buttonsView;

@property (weak, nonatomic) IBOutlet UITextField *genreField;
@property (weak, nonatomic) IBOutlet UITextView *quoteView;
@property (weak, nonatomic) IBOutlet UITextField *recommendedField;
@property (weak, nonatomic) IBOutlet UITextField *yearField;


#pragma mark - Editing

- (IBAction)starPressed:(id)sender;
- (void)textViewDidBeginEditing:(UITextView *)textView;
- (void)textViewDidEndEditing:(UITextView *)textView;
- (void)insertImage:(UIImage *)pickedImage;
- (void)toggleButtonsView;
- (void)showDetails;


#pragma mark - Saving Wish

- (void)saveWish:(id)sender withAdditionalAssignments:(void (^)(void))assignmentsBlock;
- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex;
- (IBAction)cancel:(id)sender;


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

- (void)fetchArtworkAndInfoFromiTunesAPI;


#pragma mark - Helper functions

- (void)downloadImageWithURL:(NSURL *)url completionBlock:(void (^)(BOOL succeeded, UIImage *image))completionBlock;
- (UIImage *)resizeImage:(UIImage *)imageToResize;

@end
