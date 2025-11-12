//
//  BonjourService.h
//  iTunesDetector
//
//  Created by Azizbek Asadov on 12.11.2025.
//

@import Foundation;

NS_ASSUME_NONNULL_BEGIN

@interface BonjourService : NSObject <NSNetServiceBrowserDelegate, NSNetServiceDelegate>

- (void)startBrowsing;

@end

NS_ASSUME_NONNULL_END
