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
{
	AVAudioRecorder *audioRecorder;
}

@property (strong, nonatomic) NSNumber *shouldShowWarning;

- (IBAction)timerButtonPressed:(id)sender;
@property (weak, nonatomic) IBOutlet UIButton *timerButton;

@end
