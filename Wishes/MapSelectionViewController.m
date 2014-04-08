//
//  MapSelectionViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 02.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "MapSelectionViewController.h"
#import "AddTravelWishViewController.h"

@interface MapSelectionViewController ()

@end

@implementation MapSelectionViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
    // Do any additional setup after loading the view.
	
	
	if (self.pointAnnotation){
		[self.mapView addAnnotation:self.pointAnnotation];
		CLLocationCoordinate2D coordinates = CLLocationCoordinate2DMake(self.pointAnnotation.coordinate.latitude, self.pointAnnotation.coordinate.longitude);
		[self.mapView setCenterCoordinate:coordinates animated:YES];
	}
		
	else
		self.pointAnnotation = [[MKPointAnnotation alloc] init];
	
	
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

- (void)viewWillDisappear:(BOOL)animated
{
	[super viewWillDisappear:animated];
	
	if (self.pointAnnotation)
	{
		AddTravelWishViewController *addWishViewController = self.navigationController.viewControllers[[self.navigationController.viewControllers count] -1];
		addWishViewController.pointAnnotation = self.pointAnnotation;
	}
}


- (void)mapViewTapped:(UIGestureRecognizer *)gestureRecognizer
{
	if (gestureRecognizer.state == UIGestureRecognizerStateBegan)
	{
		[self.mapView removeAnnotation:self.pointAnnotation];
		
		// Set new annoation's coordinates
		self.pointAnnotation.coordinate = [self.mapView convertPoint:[gestureRecognizer locationInView:self.mapView] toCoordinateFromView:self.mapView];
		self.pointAnnotation.title = @"Selected Location";
		
		[self.mapView addAnnotation:self.pointAnnotation];
		
	}
}




- (IBAction)setArea:(id)sender {
}

@end
