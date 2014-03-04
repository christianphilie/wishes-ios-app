//
//  DDMenuViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 26.02.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "SelectListViewController.h"

@interface SelectListViewController ()

@end

@implementation SelectListViewController


- (void)viewDidLoad
{
    [super viewDidLoad];
    // Do any additional setup after loading the view.
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    //TODO: This could also - and maybe better - be done with a custom segue
    switch (indexPath.section) {
        case 0:
            switch (indexPath.row) {
                case 0:
                    [self switchList:@"Wish"];
                    break;
                case 1:
                    [self switchList:@"Biggest"]; //TODO: change performFetchForEntity for this case
                    
                default:
                    break;
            }
            break;
            
        case 1:
            switch (indexPath.row) {
                case 0:
                    [self switchList:@"AchieveWish"];
                    break;
                case 1:
                    [self switchList:@"DoWish"];
                    break;
                case 2:
                    [self switchList:@"EatWish"];
                    break;
                case 3:
                    [self switchList:@"LearnWish"];
                    break;
                case 4:
                    [self switchList:@"ListenWish"];
                    break;
                case 5:
                    [self switchList:@"PurchaseWish"];
                    break;
                case 6:
                    [self switchList:@"ReadWish"];
                    break;
                case 7:
                    [self switchList:@"TravelWish"];
                    break;
                case 8:
                    [self switchList:@"WatchWish"];
                    break;
                    
                default:
                    break;
            }
            
        default:
            break;
    }
}


- (void)switchList:(NSString *)category
{
    [self.overviewViewController performFetchForEntity:category];
    [self dismissViewControllerAnimated:YES completion:nil];
}


- (IBAction)showSettings:(id)sender {
    
}

- (IBAction)done:(id)sender
{
	[self dismissViewControllerAnimated:YES completion:nil];
}


@end
