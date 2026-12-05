#import <UIKit/UIKit.h>
#import <CoreFoundation/CoreFoundation.h>

// 1. Hook NSUserDefaults (Dùng containsString để quét rộng hơn)
%hook NSUserDefaults

- (id)objectForKey:(NSString *)defaultName {
    if ([defaultName.lowercaseString containsString:@"cash"] || [defaultName.lowercaseString containsString:@"money"]) {
        return @(999999999);
    }
    return %orig;
}

- (NSInteger)integerForKey:(NSString *)defaultName {
    if ([defaultName.lowercaseString containsString:@"cash"] || [defaultName.lowercaseString containsString:@"money"]) {
        return 999999999;
    }
    return %orig;
}

- (void)setObject:(id)value forKey:(NSString *)defaultName {
    if ([defaultName.lowercaseString containsString:@"cash"] || [defaultName.lowercaseString containsString:@"money"]) {
        %orig(@(999999999), defaultName);
        return;
    }
    %orig;
}

- (void)setInteger:(NSInteger)value forKey:(NSString *)defaultName {
    if ([defaultName.lowercaseString containsString:@"cash"] || [defaultName.lowercaseString containsString:@"money"]) {
        %orig(999999999, defaultName);
        return;
    }
    %orig;
}

%end

// 2. Hook CFPreferences (Dành cho các game Unity dùng lõi iOS)
%hook NSObject
+ (id)CFPreferencesCopyAppValue_orig:(CFStringRef)key appID:(CFStringRef)appID {
    NSString *keyStr = (__bridge NSString *)key;
    if ([keyStr.lowercaseString containsString:@"cash"] || [keyStr.lowercaseString containsString:@"money"]) {
        return @(999999999);
    }
    return %orig;
}
%end