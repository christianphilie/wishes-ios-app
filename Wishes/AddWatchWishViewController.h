//
//  AddWatchWishViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 04.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AddMediaWishViewController.h"
#import "WatchWish.h"

@interface AddWatchWishViewController : AddMediaWishViewController

@property (strong, nonatomic) WatchWish *wish;

#pragma mark - IBOutlets

@property (weak, nonatomic) IBOutlet UITextField *mainField;

@property (weak, nonatomic) IBOutlet UIView *mediaContentView;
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

- (IBAction)requestImagePicker:(id)sender;
- (IBAction)pastePasteboardContent:(id)sender;
- (IBAction)requestArtworkLookup:(id)sender;

- (IBAction)showDetails:(id)sender;

@end
