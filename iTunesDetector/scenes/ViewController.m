//
//  ViewController.m
//  iTunesDetector
//
//  Created by Azizbek Asadov on 12.11.2025.
//

#import "ViewController.h"
#import "BonjourService.h"

@interface ViewController()

@property (strong, nonatomic) BonjourService *service;
@property (weak, nonatomic) IBOutlet NSButton *startButton;

@end

@implementation ViewController

- (BonjourService *)service {
    if (!_service) {
        _service = [[BonjourService alloc] init];
    }
    
    return _service;
}

- (IBAction)startBrowsingPressed:(id)sender {
    [self.service startBrowsing];
}

@end
