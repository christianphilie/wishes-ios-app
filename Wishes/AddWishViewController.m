//
//  AddWishViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 19.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AddWishViewController.h"

#import "HiddenTableViewCell.h"
#import "ResultsCollectionViewController.h"
#import "DetailTextViewController.h"
#import <MobileCoreServices/UTCoreTypes.h>

@interface AddWishViewController ()

@end

@implementation AddWishViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
	
	detailsShown = NO;
	
	imgWidth = 320.0;
	imageRepresentationQuality = 0.5; //TODO: find perfect value
	thumbnailRepresentationQuality = 0.5;
	
	imageInserted = NO;
    buttonsViewShown = NO;
	
	saveWithoutLabel = NO;
	
	self.label = @"";
	self.rating = @1;
	
	// Prevent keyboard from hiding input fields
	[[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(keyboardWillShow:)
                                                 name:UIKeyboardWillShowNotification
                                               object:nil];
	
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(keyboardWillHide:)
                                                 name:UIKeyboardWillHideNotification
                                               object:nil];
}

- (void)viewWillAppear:(BOOL)animated
{
	[super viewWillAppear:animated];
	
	self.color = wishesHandler.categories[self.category][@"color"];
	self.navigationController.navigationBar.tintColor = self.color;
	[[UITextView appearance] setTextColor:self.color];
	[[UITextView appearance] setTintColor:self.color];
	
	if (self.wishToEdit) {
		self.navigationItem.rightBarButtonItem = nil;
		[self loadWishToEdit];
	}
	
	if (self.selectedResult != nil) {
		[self fillFieldsWithSelectedResultData];
		[self showDetails];
	}
	
	if (self.selectedResultImage != nil) {
		[self insertImage:self.selectedResultImage];
	}
}

- (void)viewWillDisappear:(BOOL)animated
{
	[super viewWillDisappear:animated];
	
	if (self.wishToEdit)
	{
		//TODO: save (or update) wish
	}
}


- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
	if ([segue.destinationViewController isKindOfClass:[ResultsCollectionViewController class]])
	{
		ResultsCollectionViewController *resultsCollectionViewController = (ResultsCollectionViewController *)[segue destinationViewController];
		resultsCollectionViewController.category = self.category;
		resultsCollectionViewController.searchInfos = [self collectSearchInfos];
	}
	else if ([segue.destinationViewController isKindOfClass:[DetailTextViewController class]])
	{
		UILabel *selectedCellLabel = [self.tableView cellForRowAtIndexPath:[self.tableView indexPathForSelectedRow]].contentView.subviews[0];
		
		DetailTextViewController *detailTextViewController = ((DetailTextViewController *)segue.destinationViewController);
		[detailTextViewController setTitleText:segue.identifier];
		[detailTextViewController setSourceLabel:selectedCellLabel];
		
		if (![segue.identifier isEqualToString:selectedCellLabel.text])
			[detailTextViewController setDetailText:selectedCellLabel.text];
	}
}


#pragma mark - Editing of already stored with

- (void)loadWishToEdit
{
	self.wish = self.wishToEdit;
}


#pragma mark - Keyboard scrolling

- (void)keyboardWillShow:(NSNotification *)notification
{
    CGSize keyboardSize = [[[notification userInfo] objectForKey:UIKeyboardFrameBeginUserInfoKey] CGRectValue].size;
	CGFloat topHeight = self.navigationController.navigationBar.frame.size.height + self.tableView.sectionHeaderHeight + self.tableView.sectionFooterHeight;
	
    UIEdgeInsets contentInsets = UIEdgeInsetsMake(topHeight, 0.0, (keyboardSize.height) + 4.0, 0.0);
	
	self.tableView.contentInset = contentInsets;
	self.tableView.scrollIndicatorInsets = contentInsets;
	[self.tableView scrollToRowAtIndexPath:[self.tableView indexPathForSelectedRow] atScrollPosition:UITableViewScrollPositionTop animated:YES];
}

- (void)keyboardWillHide:(NSNotification *)notification
{
	CGFloat topHeight = self.navigationController.navigationBar.frame.size.height + self.tableView.sectionHeaderHeight + self.tableView.sectionFooterHeight;
	
    self.tableView.contentInset = UIEdgeInsetsMake(topHeight, 0.0, 0.0, 0.0);
    self.tableView.scrollIndicatorInsets = UIEdgeInsetsMake(topHeight, 0.0, 0.0, 0.0);
}


#pragma mark - Table View layout adjustments

- (void)viewDidDisappear:(BOOL)animated
{
	[super viewDidDisappear:animated];
	[self.tableView deselectRowAtIndexPath:[self.tableView indexPathForSelectedRow] animated:NO];
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
	// Adjust row height for image
	if (imageInserted && indexPath.section == 1 && indexPath.row == 0) {
		return self.image.size.height / 2.0;
	}
	
	// Hide detail cells
	if (detailsShown) {
		if (indexPath.section == 2) {
			return 0.0;
		}
	} else {
		if (indexPath.section >= 3) {
			return 0.0;
		}
	}
	
	return [super tableView:tableView heightForRowAtIndexPath:indexPath];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
	// Hide detail cells
	if (detailsShown) {
		if (indexPath.section == 2) {
			return [[HiddenTableViewCell alloc] init];
		}
	} else {
		if (indexPath.section >= 3) {
			return [[HiddenTableViewCell alloc] init];
		}
	}
	
	return [super tableView:tableView cellForRowAtIndexPath:indexPath];
}


#pragma mark - Editing

- (IBAction)starPressed:(id)sender
{
	UIButton *starButton = (UIButton *)sender;
	int starNumber = (int)starButton.tag;
	UIView *superView = [sender superview];
	
	for (int i = 1; i <= starNumber; i++) {
		UIButton *button = (UIButton *)[superView viewWithTag:i];
		[button setImage:[UIImage imageNamed:[NSString stringWithFormat:@"Star%@", self.category]] forState:UIControlStateNormal]; //TODO: build dynamically from Category string
		if (i == 6) {
			[button setImage:[UIImage imageNamed:[NSString stringWithFormat:@"Star%@Big", self.category]] forState:UIControlStateNormal];
		}
	}
	for (int i = starNumber + 1; i <= 6; i++) {
		UIButton *button = (UIButton *)[superView viewWithTag:i];
		[button setImage:[UIImage imageNamed:@"Dot"] forState:UIControlStateNormal];
		if (i == 6) {
			[button setImage:[UIImage imageNamed:@"DotBig"] forState:UIControlStateNormal];
		}
	}
	
	self.rating = [NSNumber numberWithInt:starNumber];
}

- (void)insertImage:(UIImage *)pickedImage
{
	self.image = [WishesHandler resizeImage:pickedImage toWidth:imgWidth];
	
	// Create ImageView in mediaContentView
	UIImageView *imgView = [[UIImageView alloc] initWithFrame:self.mediaContentView.frame];
	imgView.image = self.image;
	
	// Set TapGestureRecognizer to display buttons above image
	UITapGestureRecognizer *imgTapRecognizer = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(toggleButtonsView)];
    imgTapRecognizer.numberOfTapsRequired = 1;
    imgView.userInteractionEnabled = YES;
    [imgView addGestureRecognizer:imgTapRecognizer];
	buttonsViewShown = NO;
	
	// Resize cell for image
	imageInserted = YES;
	[self.tableView beginUpdates];
    [self.tableView endUpdates];
	
	// Insert image animated
	imgView.alpha = 0.0;
	CGRect newFrame = imgView.frame;
	newFrame.size.height = self.image.size.height / 2.0;
	imgView.frame = newFrame;
	[self.mediaContentView addSubview:imgView];
	[UIView animateWithDuration:0.5 animations:^{
		imgView.alpha = 1.0;
	}];
	
}

- (void)toggleButtonsView
{
	if (buttonsViewShown) {
		self.buttonsView.alpha = 1.0;
		[UIView animateWithDuration:0.2 animations:^{
			self.buttonsView.alpha = 0.0;
		} completion:^(BOOL finished){
			[self.mediaContentView sendSubviewToBack:self.buttonsView];
		}];
	} else {
		self.buttonsView.alpha = 0.0;
		[self.mediaContentView bringSubviewToFront:self.buttonsView];
		[UIView animateWithDuration:0.2 animations:^{
			self.buttonsView.alpha = 1.0;
		}];
	}
	buttonsViewShown = !buttonsViewShown;
}

- (void)showDetails
{
	detailsShown = YES;
	[self.tableView beginUpdates];
	[self.tableView endUpdates];
	[self.tableView reloadData];
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField
{
	[textField resignFirstResponder];
	
	if (textField == self.mainField)
	{
		ResultsCollectionViewController *resultsCollectionViewController = [[UIStoryboard storyboardWithName:@"MainStoryboard" bundle:nil] instantiateViewControllerWithIdentifier:@"ResultsCollectionViewController"];
		resultsCollectionViewController.category = self.category;
		resultsCollectionViewController.searchInfos = [self collectSearchInfos];
		[self.navigationController pushViewController:resultsCollectionViewController animated:YES];
	}
	
	return YES;
}


#pragma mark - Saving Wish

- (IBAction)saveWish:(id)sender
{
//	if ([self.label isEqualToString:@""] && !saveWithoutLabel) {
//		UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Oops!" message:@"Are you sure you want to create the wish without a title?" delegate:self cancelButtonTitle:@"Cancel" otherButtonTitles:@"Create", nil];
//		[alert show];
//	}
	
	// Create a new managed object
	NSManagedObjectContext *context = [appDelegate managedObjectContext];
	self.wish = [NSEntityDescription insertNewObjectForEntityForName:wishesHandler.categories[self.category][@"entity"] inManagedObjectContext:context];
	
	self.wish.rating = self.rating;
	self.wish.image = UIImageJPEGRepresentation(self.image, imageRepresentationQuality);
	self.wish.thumbnail = UIImageJPEGRepresentation([WishesHandler resizeImage:self.image toWidth:92], thumbnailRepresentationQuality);
	
	self.wish.recommendedBy = self.recommendedField.text;
}

- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex
{
	if (buttonIndex == 1) { // If the user wants to create the wish although it has no label
		saveWithoutLabel = true;
		[self saveWish:self];
	}
}

- (IBAction)cancel:(id)sender
{
	[self dismissViewControllerAnimated:YES completion:nil];
}


#pragma mark - Image Picker

- (IBAction)requestImagePicker:(id)sender
{
	if ([UIImagePickerController isSourceTypeAvailable:UIImagePickerControllerSourceTypeCamera]) {
		UIActionSheet *actionSheet = [[UIActionSheet alloc] initWithTitle:nil delegate:self cancelButtonTitle:@"Cancel" destructiveButtonTitle:nil otherButtonTitles:@"Take Picture", @"Choose Existing", nil];
		[actionSheet showInView:[UIApplication sharedApplication].keyWindow];
	} else {
		[self presentImagePickerWithSourceType:UIImagePickerControllerSourceTypeSavedPhotosAlbum];
	}
}

- (void)willPresentActionSheet:(UIActionSheet *)actionSheet
{
    [actionSheet.subviews enumerateObjectsUsingBlock:^(UIView *subview, NSUInteger idx, BOOL *stop) {
        if ([subview isKindOfClass:[UIButton class]]) {
            UIButton *button = (UIButton *)subview;
			[button setTitleColor:wishesHandler.categories[self.category][@"color"] forState:UIControlStateNormal];
            NSString *buttonText = button.titleLabel.text;
            if ([buttonText isEqualToString:NSLocalizedString(@"Cancel", nil)]) {
                [button setTitleColor:wishesHandler.categories[self.category][@"color"] forState:UIControlStateNormal];
            }
        }
    }];
}

- (void)actionSheet:(UIActionSheet *)actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex
{
	if (buttonIndex == 0) {
		[self presentImagePickerWithSourceType:UIImagePickerControllerSourceTypeCamera];
	} else if (buttonIndex == 1) {
		[self presentImagePickerWithSourceType:UIImagePickerControllerSourceTypeSavedPhotosAlbum];
	}
}

- (void)presentImagePickerWithSourceType:(NSInteger)sourceType
{
	self.imagePicker = [[UIImagePickerController alloc] init];
	self.imagePicker.delegate = self;
	self.imagePicker.allowsEditing = allowImageEditing;
	self.imagePicker.mediaTypes = @[ (NSString *)kUTTypeImage ];
	self.imagePicker.sourceType = sourceType;
	[self presentViewController:self.imagePicker animated:YES completion:nil];
}


// For responding to the user accepting a newly-captured picture or movie
- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary *)info
{
	NSString *mediaType = [info objectForKey: UIImagePickerControllerMediaType];
	UIImage *editedImage;
	
    // Handle a still image capture
    if ([mediaType isEqualToString:(NSString *)kUTTypeImage]) {
        if ((editedImage = (UIImage *)[info objectForKey:UIImagePickerControllerEditedImage])) {
			[self insertImage:editedImage];
		} else {
			[self insertImage:(UIImage *)[info objectForKey:UIImagePickerControllerOriginalImage]];
		}
		
    }
	
	/*
	 // Handle a movie capture
	 if (mediaType isEqualToString:(NSString *)kUTTypeMovie) {
	 
	 NSString *moviePath = [[info objectForKey:
	 UIImagePickerControllerMediaURL] path];
	 
	 if (UIVideoAtPathIsCompatibleWithSavedPhotosAlbum (moviePath)) {
	 UISaveVideoAtPathToSavedPhotosAlbum (
	 moviePath, nil, nil, nil);
	 }
	 }
	 */
	
	[self dismissViewControllerAnimated:YES completion:nil];
}


#pragma mark - Get Pasteboard Content

- (IBAction)pastePasteboardContent:(id)sender
{
	UIPasteboard *pasteboard = [UIPasteboard generalPasteboard];
	if ([pasteboard containsPasteboardTypes:UIPasteboardTypeListImage] && pasteboard.image != nil) {
		[self insertImage:pasteboard.image];
	} else {
		UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Oops!" message:@"There is no image in your clipboard... Try to copy an image first to paste it here!" delegate:self cancelButtonTitle:nil otherButtonTitles:@"Got it!", nil];
		[alert show];
	}
}

#pragma mark - API Search

- (NSDictionary *)collectSearchInfos
{
	return [[NSDictionary alloc] init];
}

- (void)fillFieldsWithSelectedResultData
{
	
}



@end
