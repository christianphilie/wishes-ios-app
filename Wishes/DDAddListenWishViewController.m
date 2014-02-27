//
//  DDAddListenWishViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 23.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "DDAddListenWishViewController.h"
#import <MobileCoreServices/UTCoreTypes.h>

@interface DDAddListenWishViewController ()

@end

float width, height, padding, JPEGRepresentationQuality;
BOOL wantingToSaveWithEmptyLabel;

@implementation DDAddListenWishViewController

- (void)viewDidLoad
{
    [super viewDidLoad];

	self.category = @"Listen";

	width = height = 270.0f;
	padding = (320 - width) / 2.0;

	JPEGRepresentationQuality = 0.5; //TODO: find perfect value

	wantingToSaveWithEmptyLabel = false;

	[self.label setText:@""];
	self.rating = @1;
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}


#pragma mark - Editing

- (IBAction)labelEdited:(id)sender
{
	NSArray *fields = @[self.artistField.text, self.albumField.text, self.trackField.text];
	NSString *seperatorOne, *seperatorTwo;
	seperatorOne = seperatorTwo = @"";
	if (![fields[0] isEqualToString:@""] && (![fields[1] isEqualToString:@""] || ![fields[2] isEqualToString:@""])) {
		seperatorOne = @" - ";
	}
	if (![fields[1] isEqualToString:@""] && ![fields[2] isEqualToString:@""]) {
		seperatorTwo = @" - ";
	}

	[self.label setText:[NSString stringWithFormat:@"%@%@%@%@%@", self.artistField.text, seperatorOne, self.albumField.text, seperatorTwo, self.trackField.text]];
}

- (IBAction)starEntered:(id)sender
{
	UIButton *starButton = (UIButton *)sender;
	int starNumber = starButton.tag;
	UIView *superView = [sender superview];

	for (int i = 1; i <= starNumber; i++) {
		UIButton *button = (UIButton *)[superView viewWithTag:i];
		[button setImage:[UIImage imageNamed:@"StarListen"] forState:UIControlStateNormal];
		if (i == 6) {
			[button setImage:[UIImage imageNamed:@"StarListenBig"] forState:UIControlStateNormal];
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

- (void)insertPickedImage:(UIImage *)pickedImage
{
	self.image = pickedImage;

	UIImageView *imgView = [[UIImageView alloc] initWithFrame:CGRectMake(padding, padding, width, height)];
	imgView.image = self.image;
	[self.tableView.tableHeaderView addSubview:imgView];

	[self resizeTableHeader];
}

- (void)resizeTableHeader
{
	CGRect newFrame = self.tableView.tableHeaderView.frame;
	newFrame.size.height = height + padding * 2;
	self.tableView.tableHeaderView.frame = newFrame;
	[self.tableView setTableHeaderView:self.tableView.tableHeaderView];
}


#pragma mark - Saving Wish

- (IBAction)saveWish:(id)sender
{
	if ([self.label.text isEqualToString:@""] && !wantingToSaveWithEmptyLabel) {
		UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Oops!" message:@"Are you sure you want to create the wish without a title?" delegate:self cancelButtonTitle:@"Cancel" otherButtonTitles:@"Create", nil];
		[alert show];
		return;
	}

	NSManagedObjectContext *context = [appDelegate managedObjectContext];

	// Create a new managed object of type ListenWish
	self.wish = [NSEntityDescription insertNewObjectForEntityForName:@"ListenWish" inManagedObjectContext:context];

	self.wish.artist = self.artistField.text;
	self.wish.album = self.albumField.text;
	self.wish.track = self.trackField.text;

	//TODO: Implement link

	self.wish.rating = self.rating;

	self.wish.year = [NSNumber numberWithInteger:[self.yearField.text integerValue]];
	self.wish.genre = self.genreField.text;
	//TODO: Implement quote

	self.wish.recommendedBy = self.recommendedField.text;

	self.wish.label = self.label.text;
	self.wish.image = UIImageJPEGRepresentation(self.image, JPEGRepresentationQuality);

	NSError *error = nil;
	if ( ![self.wish.managedObjectContext save:&error] ) {
		//TODO: Replace this implementation with code to handle the error appropriately.
		// abort() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
		NSLog(@"Could not save to data store %@, %@", [error localizedDescription], [error userInfo]);
		abort();
	}
	[appDelegate saveContext];
	NSLog(@"saved wish: %@", self.wish);

	[[[self presentingViewController] presentingViewController] dismissViewControllerAnimated:YES completion:nil];
}

- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex
{
	if (buttonIndex == 1) { // If the user wants to create the wish although it has not label
		wantingToSaveWithEmptyLabel = true;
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
			[button setTitleColor:[[appDelegate colors] objectForKey:self.category] forState:UIControlStateNormal]; //TODO: make dynamic
            NSString *buttonText = button.titleLabel.text;
            if ([buttonText isEqualToString:NSLocalizedString(@"Cancel", nil)]) {
                [button setTitleColor:[[appDelegate colors] objectForKey:@"Default"] forState:UIControlStateNormal];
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
	self.imagePicker.allowsEditing = YES;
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
        editedImage = (UIImage *)[info objectForKey:UIImagePickerControllerEditedImage];
		editedImage = [self resizeImage:editedImage toWidth:width andHeight:height];
		[self insertPickedImage:editedImage];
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

- (UIImage *)resizeImage:(UIImage *)image toWidth:(float)width andHeight:(float)height {
	CGSize newSize = CGSizeMake(width *2, height *2);
	CGRect newRectangle = CGRectMake(0, 0, width *2, height *2);

	UIGraphicsBeginImageContext(newSize);
	[image drawInRect:newRectangle];
	UIImage *resizedImage = UIGraphicsGetImageFromCurrentImageContext();
	UIGraphicsEndImageContext();

	return resizedImage;
}


@end
