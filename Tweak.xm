#import <Foundation/Foundation.h>
#import <CoreFoundation/CoreFoundation.h>
#import <substrate.h>

// Hook NSUserDefaults (Dành cho Unity)
%hook NSUserDefaults
- (NSInteger)integerForKey:(NSString *)defaultName {
    if ([defaultName.lowercaseString containsString:@"cash"] || [defaultName.lowercaseString containsString:@"money"]) {
        return 999999999;
    }
    return %orig;
}
- (id)objectForKey:(NSString *)defaultName {
    if ([defaultName.lowercaseString containsString:@"cash"] || [defaultName.lowercaseString containsString:@"money"]) {
        return @(999999999);
    }
    return %orig;
}
%end

// Hook CFPreferences (Dành cho iOS gốc)
static CFPropertyListRef (*orig_CFPreferencesCopyAppValue)(CFStringRef key, CFStringRef applicationID);
static CFPropertyListRef new_CFPreferencesCopyAppValue(CFStringRef key, CFStringRef applicationID) {
    NSString *keyStr = (__bridge NSString *)key;
    if ([keyStr.lowercaseString containsString:@"cash"] || [keyStr.lowercaseString containsString:@"money"]) {
        return (__bridge_retained CFPropertyListRef)@(999999999);
    }
    return orig_CFPreferencesCopyAppValue(key, applicationID);
}

%ctor {
    MSHookFunction((void *)CFPreferencesCopyAppValue, (void *)new_CFPreferencesCopyAppValue, (void **)&orig_CFPreferencesCopyAppValue);
}