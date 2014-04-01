//
//  MapSelectionViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 02.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "MapSelectionViewController.h"

@interface MapSelectionViewController ()

@end

@implementation MapSelectionViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
    // Do any additional setup after loading the view.
	
	self.point = [[MKPointAnnotation alloc] init];
	
	self.longPressGestureRecognizer = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(mapViewTapped:)];
	[self.longPressGestureRecognizer setMinimumPressDuration:0.5];
	self.longPressGestureRecognizer.delegate = self;
	[self.mapView addGestureRecognizer:self.longPressGestureRecognizer];
	
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

- (void)mapViewTapped:(UIGestureRecognizer *)gestureRecognizer
{
	if (gestureRecognizer.state != UIGestureRecognizerStateBegan)
        return;
	
	[self.mapView removeAnnotation:self.point];
	
	// Add an annotation
    self.point.coordinate = [self.mapView convertPoint:[gestureRecognizer locationInView:self.mapView] toCoordinateFromView:self.mapView];
    self.point.title = @"Selected Location";
    
    [self.mapView addAnnotation:self.point];
}




@end
