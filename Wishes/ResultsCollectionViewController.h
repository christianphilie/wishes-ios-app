//
//  ResultsCollectionViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 21.03.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface ResultsCollectionViewController : UICollectionViewController <UIGestureRecognizerDelegate> {
	
	#pragma mark - Helper variables
	
	float imgWidth, imgHeight;
	
}

@property (strong, nonatomic) NSString *category;
@property (strong, nonatomic) NSString *searchQuery;

@property (weak, nonatomic) IBOutlet UIActivityIndicatorView *activityIndicator;

@property (strong, nonatomic) NSMutableArray *iTunesResults, *wikimediaImages, *otherResults;

@end
