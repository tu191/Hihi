#import "icons.h"
#import <UIKit/UIKit.h>

UIImage* FloatButtonIcon(void) {
    // Kích thước logo
    CGFloat buttonSize = 34.0f;
    CGFloat logoSize = 26.0f;
    CGFloat padding = (buttonSize - logoSize) / 2.0f;

    // Bắt đầu vẽ
    UIGraphicsBeginImageContextWithOptions(CGSizeMake(buttonSize, buttonSize), NO, [UIScreen mainScreen].scale);
    CGContextRef ctx = UIGraphicsGetCurrentContext();

    CGContextSetShouldAntialias(ctx, YES);
    CGContextSetAllowsAntialiasing(ctx, YES);

    // 1. Vẽ nền hình tròn tối mịn (Xóa viền xanh, chỉ giữ nền đen)
    CGContextAddEllipseInRect(ctx, CGRectMake(0, 0, buttonSize, buttonSize));
    [[UIColor colorWithRed:0.08f green:0.08f blue:0.10f alpha:1.0f] setFill];
    CGContextFillPath(ctx);

    // 🟢 ĐÃ XÓA ĐOẠN VẼ VIỀN XANH (CGContextSetStroke...)

    // 2. Load ảnh icon.png của bro đặt vào chính tâm
    UIImage *img = [UIImage imageNamed:@"icon.png"];
    if (img) {
        UIBezierPath *path = [UIBezierPath bezierPathWithOvalInRect:CGRectMake(padding, padding, logoSize, logoSize)];
        [path addClip];
        [img drawInRect:CGRectMake(padding, padding, logoSize, logoSize)];
    } else {
        // Fallback nếu không tìm thấy file ảnh
        NSDictionary *attrs = @{NSFontAttributeName: [UIFont boldSystemFontOfSize:16],
                                NSForegroundColorAttributeName: [UIColor whiteColor]};
        [@"M" drawInRect:CGRectMake(9, 7, 16, 20) withAttributes:attrs];
    }
    
    UIImage *finalIcon = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return finalIcon;
}