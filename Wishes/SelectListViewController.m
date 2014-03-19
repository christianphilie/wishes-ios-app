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
                    [self switchList:@"All"];
                    break;
                case 1:
                    [self switchList:@"Biggest"];
                    
                default:
                    break;
            }
            break;
            
        case 1:
            switch (indexPath.row) {
                default:
					[self switchList:[tableView cellForRowAtIndexPath:indexPath].textLabel.text];
                    break;
            }
            
        default:
            break;
    }
}

- (void)switchList:(NSString *)category
{
	[self.overviewViewController switchList:category];
    [self dismissViewControllerAnimated:YES completion:nil];
}


- (IBAction)showSettings:(id)sender {
    
}

- (IBAction)done:(id)sender
{
	[self dismissViewControllerAnimated:YES completion:nil];
}


@end
