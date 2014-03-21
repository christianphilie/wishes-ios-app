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
@property (strong, nonatomic) NSDictionary *searchInfos;

@property (strong, nonatomic) NSMutableDictionary *iTunesResults, *wikiResults, *otherResults;
@property (strong, nonatomic) NSMutableArray *loadedResultsWithImages;

@end
