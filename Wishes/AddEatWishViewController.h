//
//  AddEatWishViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 01.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AddWishViewController.h"
#import "EatWish.h"

@interface AddEatWishViewController : AddWishViewController

@property (strong, nonatomic) EatWish *wish;

#pragma mark - IBOutlets

@property (weak, nonatomic) IBOutlet UITextField *mainField;

@property (weak, nonatomic) IBOutlet UIView *mediaContentView;
@property (weak, nonatomic) IBOutlet UIView *buttonsView;

@property (weak, nonatomic) IBOutlet UITextField *cuisineField;

@property (weak, nonatomic) IBOutlet UITextView *ingredientsView;
@property (weak, nonatomic) IBOutlet UITextView *recipeView;
@property (weak, nonatomic) IBOutlet UITextView *notesView;

@property (weak, nonatomic) IBOutlet UITextField *recommendedField;


#pragma mark - IBActions

- (IBAction)starPressed:(id)sender;

- (IBAction)saveWish:(id)sender;
- (IBAction)cancel:(id)sender;

- (IBAction)requestImagePicker:(id)sender;
- (IBAction)pastePasteboardContent:(id)sender;

- (IBAction)showDetails:(id)sender;


@end
