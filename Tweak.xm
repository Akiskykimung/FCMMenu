#import <Foundation/Foundation.h>
#import <substrate.h>

// Hook vào hàm kiểm tra va chạm của Unity
%hook UnityEngine_Physics
+ (bool)CheckCapsule:(void*)start end:(void*)end radius:(float)radius layerMask:(int)layerMask {
    return false; // Luôn trả về false (không có va chạm)
}

+ (bool)CheckSphere:(void*)position radius:(float)radius layerMask:(int)layerMask {
    return false;
}
%end

// Hook hàm va chạm trực tiếp
%hook UnityEngine_Collision
- (void)OnCollisionEnter:(id)collision {
    // Không làm gì cả, bỏ qua va chạm
}
%end