#import <UIKit/UIKit.h>

/**
 * Reconstructed from class VNTEWSHDFG in TempMail (0x100160e90..0x1001618ac).
 * Uses a secure UITextField's internal subview (clearView) so UIKit/WindowServer
 * excludes child views from screenshots and screen recordings (stream-proof).
 */
@interface SecureContainerView : UIView
@property (nonatomic, strong) UITextField *textField;
@property (nonatomic, strong) UIView *clearView;
@end

@implementation SecureContainerView

- (instancetype)init {
    self = [super init];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.backgroundColor = [UIColor clearColor];
    self.userInteractionEnabled = YES;

    self.textField = [[UITextField alloc] initWithFrame:self.bounds];
    self.textField.secureTextEntry = YES;
    self.textField.userInteractionEnabled = NO;
    self.textField.backgroundColor = [UIColor clearColor];
    [super addSubview:self.textField];

    // UITextField's first subview (_UITextLayoutCanvasView / _UITextFieldCanvasView)
    // inherits the secure CALayer flag when secureTextEntry == YES.
    UIView *canvas = self.textField.subviews.firstObject;
    if (canvas) {
        self.clearView = canvas;
        self.clearView.frame = self.bounds;
        self.clearView.userInteractionEnabled = YES;
    } else {
        self.clearView = self;
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.textField.frame = self.bounds;
    if (self.clearView && self.clearView != self) {
        self.clearView.frame = self.bounds;
    }
}

- (void)addSubview:(UIView *)view {
    if (view != self.textField && self.clearView && self.clearView != self) {
        [self.clearView addSubview:view];
    } else {
        [super addSubview:view];
    }
}

@end
