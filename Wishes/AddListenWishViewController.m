//
//  AddListenWishViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 23.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "AddListenWishViewController.h"
#import "AudioRecordingViewController.h"

@interface AddListenWishViewController ()

@end

@implementation AddListenWishViewController


#pragma mark - View functions

- (void)viewDidLoad
{
    [super viewDidLoad];

	self.category = @"Listen";
	allowImageEditing = YES;
}

- (void)viewWillAppear:(BOOL)animated
{
	[super viewWillAppear:animated];
	
	if (self.tempAudioFileURL || self.wish.audio)
	{
		self.playButton.hidden = NO;
		self.stopButton.hidden = NO;
	}
	else {
		self.playButton.hidden = YES;
		self.stopButton.hidden = YES;
	}
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
	if ((self.tempAudioFileURL || self.wish.audio) && [segue.destinationViewController isKindOfClass:[AudioRecordingViewController class]])
	{
		AudioRecordingViewController *audioRecordingViewController = (AudioRecordingViewController *)segue.destinationViewController;
		audioRecordingViewController.shouldShowWarning = [NSNumber numberWithBool:YES];
	}
}


#pragma mark - Editing of already stored with

- (void)loadWishToEdit
{
	[super loadWishToEdit];
	
	self.wish = (ListenWish *)self.wishToEdit;
	
	self.artistField.text = self.wish.artist;
	self.albumField.text = self.wish.album;
	self.trackField.text = self.wish.title;
}


#pragma mark - Editing

- (IBAction)labelEditChanged:(id)sender
{
	if (!detailsShown)
	{
		self.label = self.mainField.text;
	}
	else
	{
		NSArray *fields = @[self.artistField.text, self.albumField.text, self.trackField.text];
		NSString *seperatorOne, *seperatorTwo;
		seperatorOne = seperatorTwo = @"";
		if (![fields[0] isEqualToString:@""] && (![fields[1] isEqualToString:@""] || ![fields[2] isEqualToString:@""])) {
			seperatorOne = @" - ";
		}
		if (![fields[1] isEqualToString:@""] && ![fields[2] isEqualToString:@""]) {
			seperatorTwo = @" - ";
		}
		
		self.label = [NSString stringWithFormat:@"%@%@%@%@%@", self.artistField.text, seperatorOne, self.albumField.text, seperatorTwo, self.trackField.text];
	}
}

- (IBAction)labelEditEnded:(id)sender
{
	if ( ![self.artistField.text isEqualToString:@""] &&
		 (![self.albumField.text isEqualToString:@""] || ![self.trackField.text isEqualToString:@""]) )
	{
		// [self setInfoFromiTunesAPI];
	}
}

- (IBAction)starPressed:(id)sender
{
	[super starPressed:sender];
}

- (IBAction)showDetails:(id)sender
{
	[super showDetails];
}


#pragma mark - API Search

- (void)fillFieldsWithSelectedResultData
{
	[super fillFieldsWithSelectedResultData];
	
	[self.artistField setText:self.iTunesResult[@"artistName"]];
	[self.albumField setText:self.iTunesResult[@"collectionName"]];
	
	[self.mainField setText:[NSString stringWithFormat:@"%@ - %@", self.artistField.text, self.albumField.text]];
}


#pragma mark - Saving Wish

- (IBAction)savePressed:(id)sender
{
	[super savePressed:sender];
}

- (void)prepareWishForSave
{
	[super prepareWishForSave];
	
	self.wish.artist = self.artistField.text;
	self.wish.album = self.albumField.text;
	self.wish.title = self.trackField.text;
	
	self.wish.link = self.iTunesResult[@"collectionViewUrl"]; //TODO: use affiliate link
	NSLog(@"self.iTunesResult[@collectionViewUrl]: %@", self.iTunesResult[@"collectionViewUrl"]);
	
	if (self.tempAudioFileURL)
	{
		self.wish.audio = [NSData dataWithContentsOfURL:self.tempAudioFileURL];
		
		NSError *error;
		[[[NSFileManager alloc] init] removeItemAtURL:self.tempAudioFileURL error:&error];
	}
}


#pragma mark - Image Picker

- (IBAction)requestImagePicker:(id)sender
{
	[super requestImagePicker:sender];
}


#pragma mark - Get Pasteboard Content

- (IBAction)pastePasteboardContent:(id)sender
{
	[super pastePasteboardContent:sender];
}


#pragma mark - Audio Playback

- (IBAction)playAudio:(id)sender
{
	AVAudioSession *audioSession = [AVAudioSession sharedInstance];
	NSError *error = nil;
	[audioSession setCategory:AVAudioSessionCategoryPlayback error:&error];
	
	if (self.tempAudioFileURL)
		audioPlayer = [[AVAudioPlayer alloc] initWithContentsOfURL:self.tempAudioFileURL error:&error];
	else
		audioPlayer = [[AVAudioPlayer alloc] initWithData:self.wish.audio error:&error];
	
	audioPlayer.delegate = self;
	
	if (error)
		NSLog(@"Error: %@", [error localizedDescription]);
	else {
		[audioPlayer play];
		self.playButton.hidden = YES;
	}
}

- (IBAction)stopAudio:(id)sender
{
	[audioPlayer stop];
	self.playButton.hidden = NO;
}

- (void)audioPlayerDidFinishPlaying:(AVAudioPlayer *)player successfully:(BOOL)flag
{
	self.playButton.hidden = NO;
}

@end
