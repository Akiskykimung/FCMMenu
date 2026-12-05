#import <UIKit/UIKit.h>
#import "Menu.h"

@implementation Menu

+ (instancetype)sharedInstance {
    static Menu *instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{ 
        instance = [[Menu alloc] init]; 
    });
    return instance;
}

- (void)showMenuOnWindow:(UIWindow *)window {
    // Chỉ cần hook chạy ngầm là đủ, không cần hiện nút bấm
}

@end