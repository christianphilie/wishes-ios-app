//
//  DDAddListenWishViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 23.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AddMediaWishViewController.h"
#import "ListenWish.h"
#import <AVFoundation/AVFoundation.h>

@interface AddListenWishViewController : AddMediaWishViewController <AVAudioPlayerDelegate>
{
	AVAudioPlayer *audioPlayer;
}

@property (strong, nonatomic) ListenWish *wish;
@property (strong, nonatomic) NSURL *tempAudioFileURL;

#pragma mark - IBOutlets

@property (weak, nonatomic) IBOutlet UIView *mediaContentView;
@property (weak, nonatomic) IBOutlet UIView *buttonsView;

@property (weak, nonatomic) IBOutlet UIButton *playButton;
@property (weak, nonatomic) IBOutlet UIButton *stopButton;

@property (weak, nonatomic) IBOutlet UITextField *artistField;
@property (weak, nonatomic) IBOutlet UITextField *albumField;
@property (weak, nonatomic) IBOutlet UITextField *trackField;

@property (weak, nonatomic) IBOutlet UITextField *yearField;
@property (weak, nonatomic) IBOutlet UITextField *genreField;
@property (weak, nonatomic) IBOutlet UILabel *quoteLabel;

@property (weak, nonatomic) IBOutlet UITextField *recommendedField;

@property (strong, nonatomic) IBOutletCollection(UILabel) NSArray *fieldLabels;


#pragma mark - IBActions

- (IBAction)labelEditChanged:(id)sender;
- (IBAction)labelEditEnded:(id)sender;
- (IBAction)starPressed:(id)sender;

- (IBAction)savePressed:(id)sender;

- (IBAction)requestImagePicker:(id)sender;
- (IBAction)pastePasteboardContent:(id)sender;

- (IBAction)playAudio:(id)sender;
- (IBAction)stopAudio:(id)sender;

- (IBAction)showDetails:(id)sender;


@end
