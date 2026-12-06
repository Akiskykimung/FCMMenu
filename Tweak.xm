#import <Foundation/Foundation.h>

%hook NSUserDefaults

- (NSInteger)integerForKey:(NSString *)defaultName {
    if ([defaultName.lowercaseString containsString:@"cash"] || [defaultName.lowercaseString containsString:@"money"]) {
        return 999999999;
    }
    return %orig;
}

- (void)setInteger:(NSInteger)value forKey:(NSString *)defaultName {
    if ([defaultName.lowercaseString containsString:@"cash"] || [defaultName.lowercaseString containsString:@"money"]) {
        %orig(999999999, defaultName);
        return;
    }
    %orig;
}

%end