//
//  WishAudioSampleCell.m
//  Wishes
//
//  Created by Christian Hoffmann on 08.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "WishAudioSampleCell.h"

@interface WishAudioSampleCell ()

@property (strong, nonatomic) NSTimer *timer;

@end

@implementation WishAudioSampleCell
{
	AVAudioPlayer *audioPlayer;
	float timerInterval, audioDuration;
	NSTimeInterval startingTime;
}

- (IBAction)playAudio:(id)sender
{
	AVAudioSession *audioSession = [AVAudioSession sharedInstance];
	NSError *error = nil;
	[audioSession setCategory:AVAudioSessionCategoryPlayback error:&error];
	
	audioPlayer = [[AVAudioPlayer alloc] initWithData:self.wish.audio error:&error];
	
	audioPlayer.delegate = self;
	
	if (error)
		NSLog(@"Error: %@", [error localizedDescription]);
	else {
		[audioPlayer play];
		audioDuration = audioPlayer.duration;
		self.playButton.hidden = YES;
	}
	
	timerInterval = 0.01;
	startingTime = [NSDate timeIntervalSinceReferenceDate];
	self.timer = [NSTimer scheduledTimerWithTimeInterval:timerInterval target:self selector:@selector(updateProgress) userInfo:nil repeats:YES];
}

- (void)updateProgress
{
	float progress = ([NSDate timeIntervalSinceReferenceDate] - startingTime) / audioDuration;
	self.progressView.progress = progress;
}


- (IBAction)stopAudio:(id)sender
{
	[audioPlayer stop];
	self.playButton.hidden = NO;
	
	[self.timer invalidate];
	self.progressView.progress = 0.0;
}

- (void)audioPlayerDidFinishPlaying:(AVAudioPlayer *)player successfully:(BOOL)flag
{
	self.playButton.hidden = NO;
	
	[self.timer invalidate];
	self.progressView.progress = 0.0;
}

@end
