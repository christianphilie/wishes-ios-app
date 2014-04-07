//
//  WishAudioSampleCell.h
//  Wishes
//
//  Created by Christian Hoffmann on 08.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <AVFoundation/AVFoundation.h>
#import "ListenWish.h"

@interface WishAudioSampleCell : UITableViewCell <AVAudioPlayerDelegate>
{
	AVAudioPlayer *audioPlayer;
}

@property (strong, nonatomic) ListenWish *wish;

@property (weak, nonatomic) IBOutlet UIButton *playButton;
@property (weak, nonatomic) IBOutlet UIProgressView *progressView;

- (IBAction)playAudio:(id)sender;
- (IBAction)stopAudio:(id)sender;

@property (weak, nonatomic) IBOutlet UIView *seperator;

@end
