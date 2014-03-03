//
//  DDAddListenWishViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 23.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AddListenWishViewController.h"
#import <MobileCoreServices/UTCoreTypes.h>

@interface AddListenWishViewController ()

@end

float imgWidth, imgHeight, imgPadding, imgPaddingBottom, JPEGRepresentationQuality;
BOOL saveWithoutLabel = NO, buttonsViewShown = NO;
UIColor *placeholderColor;

int numberOfSuggestions = 4; //TODO: display suggestions first for the user to choose from

@implementation AddListenWishViewController

- (void)viewDidLoad
{
    [super viewDidLoad];

	self.category = @"Listen";
	self.mediaIdentifier = @"music";

	[[NSUserDefaults standardUserDefaults] synchronize];
	self.iTunesStoreCountry = [[NSUserDefaults standardUserDefaults] stringForKey:@"itunes_store_country"];
	if (!self.iTunesStoreCountry) {
		[[NSUserDefaults standardUserDefaults] setValue:@"DE" forKey:@"itunes_store_country"];
		self.iTunesStoreCountry = @"DE"; //TODO: change this default assignment
	}

	imgWidth = imgHeight = 320.0;
	imgPadding = (320 - imgWidth) / 2.0;
	imgPaddingBottom = 25.0;

	JPEGRepresentationQuality = 0.5; //TODO: find perfect value

	self.quoteView.delegate = self;
	self.label = @"";
	self.rating = @1;
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

#pragma mark - Editing

- (IBAction)labelEditChanged:(id)sender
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

	self.label = [NSString stringWithFormat:@"%@%@%@%@%@", self.artistField.text, seperatorOne, self.albumField.text, seperatorTwo, self.trackField.text];
}

- (IBAction)labelEditEnded:(id)sender
{
	if ( ![self.artistField.text isEqualToString:@""] &&
		 (![self.albumField.text isEqualToString:@""] || ![self.trackField.text isEqualToString:@""]) )
	{
		// [self setInfoFromiTunesAPI];
	}
}

- (IBAction)starPressed:(id)sender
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

- (void)textViewDidBeginEditing:(UITextView *)textView
{
    if ([textView.text isEqualToString:@"Quote"]) {
		placeholderColor = textView.textColor;
		textView.text = @"";
		textView.textColor = [[appDelegate colors] objectForKey:self.category]; //optional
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

- (void)insertImage:(UIImage *)pickedImage scrollToTop:(BOOL)shouldScroll
{
	self.image = [self resizeImage:pickedImage];

	// Create UIImageView (with tap gesture recognizer to display buttons) in tableHeader to display the image
	UIImageView *imgView = [[UIImageView alloc] initWithFrame:CGRectMake(imgPadding, -imgHeight, imgWidth, imgHeight)];
	imgView.image = self.image;
	UITapGestureRecognizer *imgTapRecognizer = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(toggleButtonsView)];
    imgTapRecognizer.numberOfTapsRequired = 1;
    imgView.userInteractionEnabled = YES;
    [imgView addGestureRecognizer:imgTapRecognizer];
	[self.tableView.tableHeaderView addSubview:imgView];
	buttonsViewShown = NO;

	// Resize tableHeader
	CGRect newFrame = self.tableView.tableHeaderView.frame;
	newFrame.size.height = imgHeight + imgPadding * 2 + imgPaddingBottom;
	self.tableView.tableHeaderView.frame = newFrame;

	// Animate these changes
	[UIView animateWithDuration:0.2 animations:^{
		[self.tableView setTableHeaderView:self.tableView.tableHeaderView];
		[imgView setFrame:CGRectMake(imgPadding, imgPadding, imgWidth, imgHeight)];
	}];

	// Scroll table to the top
	if (shouldScroll) {
		[self.tableView scrollRectToVisible:CGRectMake(0, 0, 1, 1) animated:YES];
	}
}

- (void)toggleButtonsView
{
	if (buttonsViewShown) {
		self.buttonsView.alpha = 1.0;
		[UIView animateWithDuration:0.2 animations:^{
			self.buttonsView.alpha = 0.0;
		} completion:^(BOOL finished){
			[self.tableView.tableHeaderView sendSubviewToBack:self.buttonsView];
		}];
	} else {
		self.buttonsView.alpha = 0.0;
		[self.tableView.tableHeaderView bringSubviewToFront:self.buttonsView];
		[UIView animateWithDuration:0.2 animations:^{
			self.buttonsView.alpha = 1.0;
		}];
	}
	buttonsViewShown = !buttonsViewShown;
}


#pragma mark - Saving Wish

- (IBAction)saveWish:(id)sender
{
	if ([self.label isEqualToString:@""] && !saveWithoutLabel) {
		UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Oops!" message:@"Are you sure you want to create the wish without a title?" delegate:self cancelButtonTitle:@"Cancel" otherButtonTitles:@"Create", nil];
		[alert show];
		return;
	}

	NSManagedObjectContext *context = [appDelegate managedObjectContext];

	// Create a new managed object of type ListenWish
	self.wish = [NSEntityDescription insertNewObjectForEntityForName:@"ListenWish" inManagedObjectContext:context];

	self.wish.artist = self.artistField.text;
	self.wish.album = self.albumField.text;
	self.wish.title = self.trackField.text;

	self.wish.rating = self.rating;

	self.wish.year = [NSNumber numberWithInteger:[self.yearField.text integerValue]];
	self.wish.genre = self.genreField.text;
	self.wish.quote = self.quoteView.text;

	self.wish.recommendedBy = self.recommendedField.text;

	self.wish.label = self.label;
	self.wish.image = UIImageJPEGRepresentation(self.image, JPEGRepresentationQuality);
	self.wish.link = self.iTunesResult[@"collectionViewUrl"]; //TODO: use affiliate link

	self.wish.iTunesResult = self.iTunesResult;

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
		[self insertImage:editedImage scrollToTop:YES];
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
		[self insertImage:pasteboard.image scrollToTop:YES];
	} else {
		UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Oops!" message:@"There is no image in your clipboard... Try to copy an image first to paste it here!" delegate:self cancelButtonTitle:nil otherButtonTitles:@"Got it!", nil];
		[alert show];
	}


}

#pragma mark - API Search

- (IBAction)requestArtworkLookup:(id)sender
{
	[self setInfoFromiTunesAPI];
}

- (void)setInfoFromiTunesAPI
{
	// Build search string
	NSMutableString *searchString = [NSMutableString stringWithFormat:@"https://itunes.apple.com/search?country=%@&term=%@&media=%@&limit=%d", self.iTunesStoreCountry, self.label, self.mediaIdentifier, numberOfSuggestions];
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
				[self insertImage:artworkImg scrollToTop:NO];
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
