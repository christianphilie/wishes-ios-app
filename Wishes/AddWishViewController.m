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
	
	//TODO: create constants for settings!
	
	// Helper variables
	imgWidth = 320.0;
	imageRepresentationQuality = thumbnailRepresentationQuality = 0.75; //TODO: find perfect value
	imageInserted = buttonsViewShown = saveWithoutLabel = detailsShown = editing = imageChanged = NO;
	
	[[NSUserDefaults standardUserDefaults] synchronize];
	if (![[NSUserDefaults standardUserDefaults] stringForKey:@"wikimedia_language"]) {
		[[NSUserDefaults standardUserDefaults] setValue:@"en" forKey:@"wikimedia_language"]; //TODO: change this default assignment
	}
	
	if (!self.wishToEdit)
		[self.mainField becomeFirstResponder];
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
		[self showDetails];
		
		editing = YES;
		self.wishToEdit = nil;
	}
	
	if (self.selectedResult != nil) {
		[self fillFieldsWithSelectedResultData];
		[self showDetails];
	}
	
	if (self.selectedResultImage != nil) {
		[self insertImage:self.selectedResultImage animated:YES];
	}
	
	for (UILabel *fieldLabel in self.fieldLabels) {
		if (![fieldLabel.text isEqualToString:fieldLabel.restorationIdentifier]) {
			fieldLabel.textColor = wishesHandler.categories[self.category][@"color"];
			fieldLabel.tintColor = wishesHandler.categories[self.category][@"color"];
		} else {
			fieldLabel.tintColor = [UIColor colorWithRed:0.78 green:0.78 blue:0.8 alpha:1.0];
			fieldLabel.textColor = [UIColor colorWithRed:0.78 green:0.78 blue:0.8 alpha:1.0];
		}
	}
}

- (void)viewWillDisappear:(BOOL)animated
{
	[super viewWillDisappear:animated];
	
	if (editing)
	{
		[self saveWish];
	}
}

- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
	if ([segue.destinationViewController isKindOfClass:[ResultsCollectionViewController class]])
	{
		ResultsCollectionViewController *resultsCollectionViewController = (ResultsCollectionViewController *)[segue destinationViewController];
		resultsCollectionViewController.category = self.category;
		resultsCollectionViewController.searchQuery = self.mainField.text;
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
	
	self.mainField.text = self.wish.label;
	self.recommendedField.text = self.wish.recommendedBy;
	
	if (self.wish.image) {
		[self insertImage:[UIImage imageWithData:self.wish.image] animated:NO];
		imageChanged = NO;
	}
		
	[self setRating:self.wish.rating];
}


#pragma mark - Keyboard scrolling

- (void)textFieldDidBeginEditing:(UITextField *)textField
{
	UITableViewCell *cell = (UITableViewCell *) textField.superview.superview.superview;
	[self.tableView scrollToRowAtIndexPath:[self.tableView indexPathForCell:cell] atScrollPosition:UITableViewScrollPositionNone animated:YES];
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
	self.rating = [NSNumber numberWithInt:(int)((UIButton *)sender).tag];
}

- (void)setRating:(NSNumber *)rating
{
	_rating = rating;
	
//	if ([rating intValue] == 6)
//	{
//		UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Great!" message:@"Make this your new biggest wish for this category?" delegate:self cancelButtonTitle:@"No" otherButtonTitles:@"Yes!", nil];
//		[alert show];
//	}
	
	for (int i = 1; i <= [rating intValue]; i++) {
		UIButton *button = (UIButton *)[self.ratingView viewWithTag:i];
		[button setImage:[UIImage imageNamed:[NSString stringWithFormat:@"Star%@", self.category]] forState:UIControlStateNormal];
		if (i == 6) {
			[button setImage:[UIImage imageNamed:[NSString stringWithFormat:@"Star%@Big", self.category]] forState:UIControlStateNormal];
		}
	}
	for (int i = [rating intValue] + 1; i <= 6; i++) {
		UIButton *button = (UIButton *)[self.ratingView viewWithTag:i];
		[button setImage:[UIImage imageNamed:@"Dot"] forState:UIControlStateNormal];
		if (i == 6) {
			[button setImage:[UIImage imageNamed:@"DotBig"] forState:UIControlStateNormal];
		}
	}
}

- (void)insertImage:(UIImage *)pickedImage animated:(BOOL)animated
{
	if (imageInserted) // remove former image
	{
		[self.imageView removeFromSuperview];
	}
	
	self.image = [WishesHandler resizeImage:pickedImage toWidth:imgWidth];
	imageChanged = YES;
	
	// Create ImageView in mediaContentView
	self.imageView = [[UIImageView alloc] initWithFrame:self.mediaContentView.frame];
	self.imageView.image = self.image;
	
//	// Set TapGestureRecognizer to display buttons above image
//	UITapGestureRecognizer *imgTapRecognizer = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(toggleButtonsView)];
//    imgTapRecognizer.numberOfTapsRequired = 1;
//    self.imageView.userInteractionEnabled = YES;
//    [self.imageView addGestureRecognizer:imgTapRecognizer];
//	buttonsViewShown = NO;
	
	// Insert image
	imageInserted = YES;
	[self.tableView beginUpdates];
	[self.tableView endUpdates];
	if (animated)
	{
		self.imageView.alpha = 0.0;
		CGRect newFrame = self.imageView.frame;
		newFrame.size.height = self.image.size.height / 2.0;
		self.imageView.frame = newFrame;
		[self.mediaContentView insertSubview:self.imageView belowSubview:self.buttonsView];
		[UIView animateWithDuration:0.5 animations:^{
			self.imageView.alpha = 1.0;
		}];
	}
	else
	{
		CGRect newFrame = self.imageView.frame;
		newFrame.size.height = self.image.size.height / 2.0;
		self.imageView.frame = newFrame;
		[self.mediaContentView insertSubview:self.imageView belowSubview:self.buttonsView];
	}
}

//- (void)toggleButtonsView
//{
//	if (buttonsViewShown) {
//		self.buttonsView.alpha = 1.0;
//		[UIView animateWithDuration:0.2 animations:^{
//			self.buttonsView.alpha = 0.0;
//		} completion:^(BOOL finished){
//			[self.mediaContentView sendSubviewToBack:self.buttonsView];
//		}];
//	} else {
//		self.buttonsView.alpha = 0.0;
//		[self.mediaContentView bringSubviewToFront:self.buttonsView];
//		[UIView animateWithDuration:0.2 animations:^{
//			self.buttonsView.alpha = 1.0;
//		}];
//	}
//	buttonsViewShown = !buttonsViewShown;
//}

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
		resultsCollectionViewController.searchQuery = self.mainField.text;
		[self.navigationController pushViewController:resultsCollectionViewController animated:YES];
	}
	
	return YES;
}


#pragma mark - Saving Wish

- (IBAction)savePressed:(id)sender
{
	if (![self.mainField.text isEqualToString:@""])
	{
		[self saveWish];	
	}
	else
	{
		UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Oops!" message:@"Are you sure you want to create the wish without a title?" delegate:self cancelButtonTitle:@"Cancel" otherButtonTitles:@"Create", nil];
		[alert show];
	}
}

- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex
{
	if (buttonIndex == 1) {
		[self saveWish];
	}
}

- (void)saveWish
{
	[self prepareWishForSave];
	[WishesHandler saveWish:self.wish edited:editing sender:self];
}

- (void)prepareWishForSave
{
	if (!editing)
	{
		// Create a new managed object
		NSManagedObjectContext *context = [appDelegate managedObjectContext];
		self.wish = [NSEntityDescription insertNewObjectForEntityForName:wishesHandler.categories[self.category][@"entity"] inManagedObjectContext:context];
	}
	
	self.wish.label = self.mainField.text;
	
	if (self.rating)
		self.wish.rating = self.rating;
	
	if (imageChanged) {
		self.wish.image = UIImageJPEGRepresentation(self.image, imageRepresentationQuality);
		self.wish.thumbnail = UIImageJPEGRepresentation([WishesHandler resizeImage:self.image toWidth:184], thumbnailRepresentationQuality);
	}
	
	self.wish.recommendedBy = self.recommendedField.text;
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
			[self insertImage:editedImage animated:YES];
		} else {
			[self insertImage:(UIImage *)[info objectForKey:UIImagePickerControllerOriginalImage] animated:YES];
		}
		
    }
	
	/*
	 //TODO: Handle a movie capture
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
		[self insertImage:pasteboard.image animated:YES];
	} else {
		UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Oops!" message:@"There is no image in your clipboard... Try to copy an image first to paste it here!" delegate:self cancelButtonTitle:nil otherButtonTitles:@"Got it!", nil];
		[alert show];
	}
}

#pragma mark - API Search

- (void)fillFieldsWithSelectedResultData
{
	
}



@end
