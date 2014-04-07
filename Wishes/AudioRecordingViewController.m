//
//  AudioRecordingViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 07.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AudioRecordingViewController.h"
#import "AddListenWishViewController.h"

@interface AudioRecordingViewController ()

@property (strong, nonatomic) NSTimer *timer;
@property (strong, nonatomic) NSURL *audioFileURL;

@end

@implementation AudioRecordingViewController
{
	int time;
}

- (void)viewDidLoad
{
	[super viewDidLoad];
	
	if ([self.shouldShowWarning boolValue])
	{
		UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Overwrite?" message:@"Are you sure you want to record a new audio sample, overwriting the existing one?" delegate:self cancelButtonTitle:@"Cancel" otherButtonTitles:@"Record", nil];
		[alert show];
	}
	else
	{
		[self startRecording];
	}
}

- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex
{
	if (buttonIndex == 1)
		[self startRecording];
	else
	{
		AddWishViewController *addWishViewController = (AddWishViewController *)[self.navigationController viewControllers][1];
		[self.navigationController popToViewController:addWishViewController animated:YES];
	}
		
}

- (void)startRecording
{
	if (!audioRecorder.recording)
	{
		NSArray *dirPaths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
		NSString *docsDir = [dirPaths objectAtIndex:0];
		NSString *audioFilePath = [docsDir stringByAppendingPathComponent:[NSString stringWithFormat:@"audio%@.caf", [NSDate date]]];
		self.audioFileURL = [NSURL fileURLWithPath:audioFilePath];
		
		NSDictionary *recordSettings = [NSDictionary dictionaryWithObjectsAndKeys:
										[NSNumber numberWithInt:AVAudioQualityMin],
										AVEncoderAudioQualityKey,
										[NSNumber numberWithInt:16],
										AVEncoderBitRateKey,
										[NSNumber numberWithInt: 2],
										AVNumberOfChannelsKey,
										[NSNumber numberWithFloat:44100.0],
										AVSampleRateKey,
										nil];
		
		AVAudioSession *audioSession = [AVAudioSession sharedInstance];
		NSError *error = nil;
		[audioSession setCategory:AVAudioSessionCategoryRecord error:&error];
		
		audioRecorder = [[AVAudioRecorder alloc] initWithURL:self.audioFileURL settings:recordSettings error:&error];
		[audioRecorder prepareToRecord];
		[audioRecorder record];
		
		self.timer = [NSTimer scheduledTimerWithTimeInterval:1.0 target:self selector:@selector(increaseTimerCount) userInfo:nil repeats:YES];
		time = 0;
	}
}

- (void)increaseTimerCount
{
	time++;
	[self.timerLabel setText:[NSString stringWithFormat:@"00:0%d", time]]; //TODO: correctly display time
}

- (void)viewWillDisappear:(BOOL)animated
{
	[super viewWillDisappear:animated];
	
	if (audioRecorder.recording)
	{
		[audioRecorder stop];
		[self.timer invalidate];
	}
	
	if (self.audioFileURL)
	{
		AddListenWishViewController *addWishViewController = self.navigationController.viewControllers[[self.navigationController.viewControllers count] -1];
		addWishViewController.tempAudioFileURL = self.audioFileURL;
	}
}

- (IBAction)stopButtonPressed:(id)sender
{
	if (audioRecorder.recording)
	{
		[audioRecorder stop];
		[self.timer invalidate];
	}
	
	AddWishViewController *addWishViewController = (AddWishViewController *)[self.navigationController viewControllers][1];
	[self.navigationController popToViewController:addWishViewController animated:YES];
}


@end
