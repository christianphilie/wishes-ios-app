//
//  AddDoWishViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 06.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AddWishViewController.h"
#import "DoWish.h"

@interface AddDoWishViewController : AddWishViewController

@property (strong, nonatomic) DoWish *wish;

#pragma mark - IBOutlets

@property (weak, nonatomic) IBOutlet UIView *mediaContentView;
@property (weak, nonatomic) IBOutlet UIView *buttonsView;

@property (weak, nonatomic) IBOutlet UITextField *categoryField;
@property (weak, nonatomic) IBOutlet UILabel *descriptionLabel;
@property (weak, nonatomic) IBOutlet UILabel *notesLabel;

@property (weak, nonatomic) IBOutlet UITextField *recommendedField;

@property (strong, nonatomic) IBOutletCollection(UILabel) NSArray *fieldLabels;


#pragma mark - IBActions

- (IBAction)starPressed:(id)sender;

- (IBAction)savePressed:(id)sender;

- (IBAction)requestImagePicker:(id)sender;
- (IBAction)pastePasteboardContent:(id)sender;

- (IBAction)showDetails:(id)sender;

@end
