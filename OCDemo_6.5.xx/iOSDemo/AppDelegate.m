//
//  AppDelegate.m
//  iOSDemo
//
//  Created by ltz on 2025/1/5.
//

#import "AppDelegate.h"

#import <AnyThinkSDK/AnyThinkSDK.h>
#import <AppTrackingTransparency/AppTrackingTransparency.h>
#import "AdSDKManager.h"

#import "BaseNavigationController.h"
#import "PPVC.h"

@interface AppDelegate ()

@end

@implementation AppDelegate
 
- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    
    //开启Demo日志打印
    DemoLogAccess(1);
 
    //布局demoUI,无需接入
    [self setupDemoUI];
    
    // After privacy already agreed, PPVC returns without calling the block — still init/load.
    BOOL hasAgreed = [[NSUserDefaults standardUserDefaults] boolForKey:@"HasShownSDKManagement"];
    void (^startAds)(void) = ^{
        [[AdSDKManager sharedManager] initSDK];
        [[AdSDKManager sharedManager] startSplashAd];
    };
    if (hasAgreed) {
        startAds();
    } else {
        [PPVC showSDKManagementWithAgreementCallback:startAds];
    }
      
    return YES;
}

#pragma mark - lifecycle
  
#pragma mark - Demo UI 可忽略
- (void)setupDemoUI {
    self.window = [UIWindow new];
    self.window.backgroundColor = [UIColor colorWithRed:1.0 green:1.0 blue:1.0 alpha:1.0]; // kHexColor(0xffffff)
    if (@available(iOS 13.0, *)) {
       self.window.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
    }
 
    BaseNavigationController * nav = [[BaseNavigationController alloc] initWithRootViewController:[HomeViewController new]];
    self.window.rootViewController = nav;
    [self.window makeKeyAndVisible];
}

@end
