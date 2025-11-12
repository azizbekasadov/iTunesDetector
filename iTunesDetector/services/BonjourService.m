//
//  BonjourService.m
//  iTunesDetector
//
//  Created by Azizbek Asadov on 12.11.2025.
//

#import "BonjourService.h"

NS_ASSUME_NONNULL_BEGIN

@interface BonjourService() {
    NSNetServiceBrowser* browser;
    NSMutableArray* services;
}

@end

@implementation BonjourService

#pragma mark - Init

- (instancetype)init
{
    self = [super init];
    if (self) {
        browser = [[NSNetServiceBrowser alloc] init];
        browser.delegate = self;
    }
    return self;
}

- (void)startBrowsing {
    if (!browser) {
        browser = [[NSNetServiceBrowser alloc] init];
        browser.delegate = self;
    }
    
    [browser searchForServicesOfType:@"daap.tcp" inDomain:@"main"];
}

#pragma mark - private

- (void)netServiceBrowser:(NSNetServiceBrowser *)browser
           didFindService:(NSNetService *)service
               moreComing:(BOOL)moreComing {
    [services addObject:service];
    service.delegate = self;
    [service resolveWithTimeout:5];
    NSLog(@"Found a service: %@", service.description);
}

- (void)netServiceBrowser:(NSNetServiceBrowser *)browser
         didRemoveService:(NSNetService *)service
               moreComing:(BOOL)moreComing {
    [services removeObject:service];
    NSLog(@"A service was removed: %@", service);
}

- (void)netServiceDidResolveAddress:(NSNetService *)sender {
    NSString *urlString = [NSString stringWithFormat:@"https://%@:%li", sender.hostName, sender.port];
    NSURL *serviceURL = [NSURL URLWithString:urlString];
    NSLog(@"Resolved address for a service %@: %@", sender, serviceURL);
}

- (void)netService:(NSNetService *)sender
     didNotResolve:(NSDictionary<NSString *,NSNumber *> *)errorDict {
    NSLog(@"Unable to resolve an address for a service %@: %@", sender, errorDict.description);
}


@end

NS_ASSUME_NONNULL_END
