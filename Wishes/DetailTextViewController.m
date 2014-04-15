//
//  DetailTextViewController.m
//  Wishes
//
//  Created by Christian Hoffmann on 01.04.14.
//  Copyright (c) 2014 Christian Hoffmann. All rights reserved.
//

#import "DetailTextViewController.h"

@interface DetailTextViewController ()

@end

@implementation DetailTextViewController

- (void)viewDidLoad
{
    [super viewDidLoad];
    // Do any additional setup after loading the view.
	
	[self.navigationItem setTitle:self.titleText];
	[self.detailTextView setText:self.detailText];
}

//- (void)viewWillAppear:(BOOL)animated
//{
//	[super viewWillAppear:animated];
//	
//	[self.detailTextView becomeFirstResponder];
//}

- (void)viewWillDisappear:(BOOL)animated
{
	[super viewWillDisappear:animated];

	if (self.detailTextView.text.length > 0)
		self.sourceLabel.text = self.detailTextView.text;
	else
		self.sourceLabel.text = self.titleText;
}

- (void)textViewDidBeginEditing:(UITextView *)textView
{
	CGRect frame = textView.frame;
    frame.size.height = 260;
	[UIView animateWithDuration:1.0 animations:^{
		textView.frame = frame;
	}];
}

- (void)textViewDidEndEditing:(UITextView *)textView
{
    CGRect frame = textView.frame;
    frame.size.height = 480;
	textView.frame = frame;
}


#pragma mark - Clear

- (IBAction)clearPressed:(id)sender
{
	UIAlertView *alert = [[UIAlertView alloc] initWithTitle:[NSString stringWithFormat:@"Clear %@", self.titleText] message:@"Do you want to clear this?" delegate:self cancelButtonTitle:@"Cancel" otherButtonTitles:@"Clear", nil];
	[alert show];
}

- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex
{
	if (buttonIndex == 1)
		self.detailTextView.text = @""; //TODO: crashes on undo
}

@end
