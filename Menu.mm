#import <UIKit/UIKit.h>
#import "Menu.h"

// Hook vào hệ thống lưu trữ NSUserDefaults của iOS (nơi BUSSID lưu biến "cash")
%hook NSUserDefaults

- (id)objectForKey:(NSString *)defaultName {
    if ([defaultName isEqualToString:@"cash"]) {
        return @(999999999);
    }
    return %orig;
}

- (NSInteger)integerForKey:(NSString *)defaultName {
    if ([defaultName isEqualToString:@"cash"]) {
        return 999999999;
    }
    return %orig;
}

- (float)floatForKey:(NSString *)defaultName {
    if ([defaultName isEqualToString:@"cash"]) {
        return 999999999.0f;
    }
    return %orig;
}

- (void)setObject:(id)value forKey:(NSString *)defaultName {
    if ([defaultName isEqualToString:@"cash"]) {
        %orig(@(999999999));
        return;
    }
    %orig;
}

- (void)setInteger:(NSInteger)value forKey:(NSString *)defaultName {
    if ([defaultName isEqualToString:@"cash"]) {
        %orig(999999999);
        return;
    }
    %orig;
}

%end

@implementation Menu
+ (instancetype)sharedInstance {
    static Menu *instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{ instance = [[Menu alloc] init]; });
    return instance;
}

- (void)showMenuOnWindow:(UIWindow *)window {
    // Chỉ cần hook chạy ngầm là đủ, không cần hiện nút bấm
}
@end