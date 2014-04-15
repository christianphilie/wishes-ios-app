//
//  AudioRecordingViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 07.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <AVFoundation/AVFoundation.h>

@interface AudioRecordingViewController : UIViewController <AVAudioRecorderDelegate>

@property (strong, nonatomic) NSNumber *shouldShowWarning;
@property (weak, nonatomic) IBOutlet UILabel *timerLabel;

- (IBAction)stopButtonPressed:(id)sender;

@end
