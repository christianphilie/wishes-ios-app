//
//  WishRatingCell.m
//  Wishes
//
//  Created by Christian Hoffmann on 06.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "WishRatingCell.h"

@implementation WishRatingCell

- (IBAction)starPressed:(id)sender
{
	[self changeRating:[NSNumber numberWithInt:(int)((UIButton *)sender).tag]];
}

- (void)changeRating:(NSNumber *)rating
{
	//	if ([rating intValue] == 6)
	//	{
	//		UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Great!" message:@"Make this your new biggest wish for this category?" delegate:self cancelButtonTitle:@"No" otherButtonTitles:@"Yes!", nil];
	//		[alert show];
	//	}
	
	for (int i = 1; i <= [rating intValue]; i++) {
		UIButton *button = (UIButton *)[self.ratingView viewWithTag:i];
		[button setImage:[UIImage imageNamed:[NSString stringWithFormat:@"StarWhite%@", self.wish.category]] forState:UIControlStateNormal];
		if (i == 6) {
			[button setImage:[UIImage imageNamed:[NSString stringWithFormat:@"StarWhite%@Big", self.wish.category]] forState:UIControlStateNormal];
		}
	}
	for (int i = [rating intValue] + 1; i <= 6; i++) {
		UIButton *button = (UIButton *)[self.ratingView viewWithTag:i];
		[button setImage:[UIImage imageNamed:@"DotWhite"] forState:UIControlStateNormal];
		if (i == 6) {
			[button setImage:[UIImage imageNamed:@"DotWhiteBig"] forState:UIControlStateNormal];
		}
	}
	
	self.wish.rating = rating;
	[appDelegate saveContext];
}

@end
