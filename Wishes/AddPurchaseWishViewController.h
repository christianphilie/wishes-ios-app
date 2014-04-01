//
//  AddPurchaseWishViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 01.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AddWishViewController.h"
#import "PurchaseWish.h"

@interface AddPurchaseWishViewController : AddWishViewController

@property (strong, nonatomic) PurchaseWish *wish;

#pragma mark - IBOutlets

@property (weak, nonatomic) IBOutlet UITextField *mainField;

@property (weak, nonatomic) IBOutlet UIView *mediaContentView;
@property (weak, nonatomic) IBOutlet UIView *buttonsView;

@property (weak, nonatomic) IBOutlet UITextField *retailerField;
@property (weak, nonatomic) IBOutlet UITextField *manufacturerField;

@property (weak, nonatomic) IBOutlet UILabel *descriptionLabel;

@property (weak, nonatomic) IBOutlet UITextField *recommendedField;

#pragma mark - IBActions

- (IBAction)starPressed:(id)sender;

- (IBAction)saveWish:(id)sender;
- (IBAction)cancel:(id)sender;

- (IBAction)requestImagePicker:(id)sender;
- (IBAction)pastePasteboardContent:(id)sender;

- (IBAction)showDetails:(id)sender;

@end
