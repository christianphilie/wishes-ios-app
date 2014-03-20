//
//  DDAddListenWishViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 23.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AddMediaWishViewController.h"
#import "ListenWish.h"

@interface AddListenWishViewController : AddMediaWishViewController

@property (strong, nonatomic) ListenWish *wish;

#pragma mark - IBOutlets

@property (weak, nonatomic) IBOutlet UITextField *mainField;

@property (weak, nonatomic) IBOutlet UIView *mediaContentView;
@property (weak, nonatomic) IBOutlet UIView *buttonsView;

@property (weak, nonatomic) IBOutlet UITextField *artistField;
@property (weak, nonatomic) IBOutlet UITextField *albumField;
@property (weak, nonatomic) IBOutlet UITextField *trackField;

@property (weak, nonatomic) IBOutlet UITextField *yearField;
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
- (IBAction)requestAPISearch:(id)sender;

- (IBAction)showDetails:(id)sender;


@end
