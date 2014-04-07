//
//  WishMapCell.h
//  Wishes
//
//  Created by Christian Hoffmann on 08.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <MapKit/MapKit.h>

#import "TravelWish.h"

@interface WishMapCell : UITableViewCell

@property (weak, nonatomic) IBOutlet MKMapView *mapView;

@property (strong, nonatomic) MKPointAnnotation *pointAnnotation;

@property (weak, nonatomic) IBOutlet UIView *seperator;

@end
