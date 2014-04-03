//
//  AddTravelWishViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 02.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AddWishViewController.h"
#import "TravelWish.h"

@interface AddTravelWishViewController : AddWishViewController

@property (strong, nonatomic) TravelWish *wish;

#pragma mark - IBOutlets

@property (weak, nonatomic) IBOutlet UIView *mediaContentView;
@property (weak, nonatomic) IBOutlet UIView *buttonsView;

@property (weak, nonatomic) IBOutlet UITextField *placeField;
@property (weak, nonatomic) IBOutlet UITextField *cityField;
@property (weak, nonatomic) IBOutlet UITextField *stateOrcountryField;
@property (weak, nonatomic) IBOutlet UITextField *continentField;

@property (weak, nonatomic) IBOutlet UITextField *regionField;
@property (weak, nonatomic) IBOutlet UITextField *poiField;
@property (weak, nonatomic) IBOutlet UILabel *addressLabel;

@property (weak, nonatomic) IBOutlet UILabel *descriptionLabel;

@property (weak, nonatomic) IBOutlet UITextField *recommendedField;

#pragma mark - IBActions

- (IBAction)starPressed:(id)sender;

- (IBAction)saveWish:(id)sender;
- (IBAction)cancel:(id)sender;

- (IBAction)pastePasteboardContent:(id)sender;

- (IBAction)showDetails:(id)sender;

@end
