//
//  AddMediaWishViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 19.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AddMediaWishViewController.h"

#import "HiddenTableViewCell.h"
#import <MobileCoreServices/UTCoreTypes.h>

@interface AddMediaWishViewController () 

@end

@implementation AddMediaWishViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
	
	[[NSUserDefaults standardUserDefaults] synchronize];
	self.iTunesStoreCountry = [[NSUserDefaults standardUserDefaults] stringForKey:@"itunes_store_country"];
	if (!self.iTunesStoreCountry) {
		[[NSUserDefaults standardUserDefaults] setValue:@"DE" forKey:@"itunes_store_country"];
		self.iTunesStoreCountry = @"DE"; //TODO: change this default assignment
	}
	
	imgWidth = imgHeight = 320.0;
	JPEGRepresentationQuality = 0.5; //TODO: find perfect value
	
	imageInserted = NO;
    buttonsViewShown = NO;
	
	saveWithoutLabel = NO;
	
	self.quoteView.delegate = self;
	self.label = @"";
	self.rating = @1;
}


#pragma mark - Table View layout adjustments

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
	// Adjust row height for image
	if (imageInserted && indexPath.section == 1 && indexPath.row == 0) {
		return imgHeight;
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

- (void)textViewDidBeginEditing:(UITextView *)textView
{
    if ([textView.text isEqualToString:@"Quote"]) {
		placeholderColor = textView.textColor;
		textView.text = @"";
		textView.textColor = wishesHandler.categories[self.category][@"color"];; //optional
    }
    [textView becomeFirstResponder];
}

- (void)textViewDidEndEditing:(UITextView *)textView
{
    if ([textView.text isEqualToString:@""]) {
        textView.text = @"Quote";
        textView.textColor = placeholderColor;
    }
    [textView resignFirstResponder];
}

- (void)insertImage:(UIImage *)pickedImage
{
	self.image = [self resizeImage:pickedImage];
	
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
	newFrame.size.height = imgHeight;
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


#pragma mark - Saving Wish

- (void)saveWish:(id)sender withAdditionalAssignments:(void (^)(void))assignmentsBlock
{
	if ([self.label isEqualToString:@""] && !saveWithoutLabel) {
		UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Oops!" message:@"Are you sure you want to create the wish without a title?" delegate:self cancelButtonTitle:@"Cancel" otherButtonTitles:@"Create", nil];
		[alert show];
		return;
	}
	
	NSManagedObjectContext *context = [appDelegate managedObjectContext];
	//TODO: instead use wishesHandler everywhere
	
	// Create a new managed object of type ListenWish
	self.wish = [NSEntityDescription insertNewObjectForEntityForName:wishesHandler.categories[self.category][@"entity"] inManagedObjectContext:context];
	
	self.wish.genre = self.genreField.text;
	self.wish.image = UIImageJPEGRepresentation(self.image, JPEGRepresentationQuality);
	self.wish.iTunesResult = self.iTunesResult;
	self.wish.label = self.label;
	self.wish.link = self.iTunesResult[@"collectionViewUrl"]; //TODO: use affiliate link
	self.wish.quote = [self.quoteView.text isEqualToString:@"Quote"] ? @"" : self.quoteView.text;
	self.wish.rating = self.rating;
	self.wish.recommendedBy = self.recommendedField.text;
	self.wish.year = [NSNumber numberWithInteger:[self.yearField.text integerValue]];
	
	
	assignmentsBlock();
	
	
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
		saveWithoutLabel = true;
		[self saveWish:self withAdditionalAssignments:nil]; //TODO: fetch additional arguments from subclass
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
        editedImage = (UIImage *)[info objectForKey:UIImagePickerControllerEditedImage];
		[self insertImage:editedImage];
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

- (void)fetchArtworkAndInfoFromiTunesAPI
{
	// Build search string
	NSMutableString *searchString = [NSMutableString stringWithFormat:@"https://itunes.apple.com/search?country=%@&term=%@&media=%@&limit=%d", self.iTunesStoreCountry, self.label, self.iTunesMediaIdentifier, 4];
	NSURL *searchURL = [NSURL URLWithString:[searchString stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding]];
	
	// Load JSON data from iTunes API
	NSData *searchData = [NSData dataWithContentsOfURL:searchURL];
	
	// Parse received JSON data
	NSError *error;
	NSDictionary *jsonObject;
	if ((jsonObject = [NSJSONSerialization JSONObjectWithData:searchData options:NSJSONReadingMutableLeaves error:&error]) &&
		[jsonObject[@"resultCount"] intValue] > 0) {
		
		
		self.iTunesResult = jsonObject[@"results"][0];
		
		// Load hi-res artwork from iTunes
		NSMutableString *artworkLocation = [NSMutableString stringWithString:self.iTunesResult[@"artworkUrl100"]];
		[artworkLocation replaceOccurrencesOfString:@"100x100"
										 withString:@"600x600"
											options:NSLiteralSearch
											  range:NSMakeRange(0, [artworkLocation length])];
		
		NSURL *artworkURL = [NSURL URLWithString:artworkLocation];
		
		// Download the image asynchronously
        [self downloadImageWithURL:artworkURL completionBlock:^(BOOL succeeded, UIImage *artworkImg) {
			if (succeeded) {
				// Insert artwork as image
				[self insertImage:artworkImg];
            }
        }];
		
		
		// Set genre from iTunes
		self.genreField.text = self.iTunesResult[@"primaryGenreName"];
	}
}


#pragma mark - Helper functions

- (void)downloadImageWithURL:(NSURL *)url completionBlock:(void (^)(BOOL succeeded, UIImage *image))completionBlock
{
    NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:url];
	[NSURLConnection sendAsynchronousRequest:request queue:[NSOperationQueue mainQueue] completionHandler:^(NSURLResponse *response, NSData *data, NSError *error) {
		if ( !error ) {
			UIImage *image = [[UIImage alloc] initWithData:data];
			completionBlock(YES,image);
		} else {
			completionBlock(NO,nil);
		}
	}];
}

- (UIImage *)resizeImage:(UIImage *)imageToResize
{
	imgHeight = ((imgWidth / imageToResize.size.width) * imageToResize.size.height);
	CGSize newSize = CGSizeMake(imgWidth *2, imgHeight *2);
	CGRect newRectangle = CGRectMake(0, 0, imgWidth *2, imgHeight *2);
	
	UIGraphicsBeginImageContext(newSize);
	[imageToResize drawInRect:newRectangle];
	UIImage *resizedImage = UIGraphicsGetImageFromCurrentImageContext();
	UIGraphicsEndImageContext();
	
	return resizedImage;
}

@end
