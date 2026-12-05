#import <UIKit/UIKit.h>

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
        %orig(@(999999999), defaultName);
        return;
    }
    %orig;
}

- (void)setInteger:(NSInteger)value forKey:(NSString *)defaultName {
    if ([defaultName isEqualToString:@"cash"]) {
        %orig(999999999, defaultName);
        return;
    }
    %orig;
}

%end