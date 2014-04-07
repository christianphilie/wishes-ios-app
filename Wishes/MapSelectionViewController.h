//
//  MapSelectionViewController.h
//  Wishes
//
//  Created by Christian Hoffmann on 02.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <MapKit/MapKit.h>

#import "TravelWish.h"

@interface MapSelectionViewController : UIViewController <MKMapViewDelegate, UIGestureRecognizerDelegate>

@property (weak, nonatomic) IBOutlet MKMapView *mapView;

@property (strong, nonatomic) UILongPressGestureRecognizer *longPressGestureRecognizer;
@property (strong, nonatomic) MKPointAnnotation *pointAnnotation;

- (IBAction)setArea:(id)sender;


@end
