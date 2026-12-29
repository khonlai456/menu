#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
#import <MetalKit/MetalKit.h>
#import <UIKit/UIKit.h>
#import <objc/message.h>
#include <CoreFoundation/CoreFoundation.h>
#include <vector>

#include "BreakpointAim.hpp"
#include "ConfigManager.hpp"
#include "GameTypes.hpp"
#include "MemoryReader.hpp"

#ifdef __has_include
#  if __has_include("imgui.h")
#    include "imgui.h"
#    include "imgui_impl_metal.h"
#    define HAS_IMGUI 1
#  endif
#endif

// Defined in SecureView.mm
@interface SecureContainerView : UIView
@property (nonatomic, strong) UITextField *textField;
@property (nonatomic, strong) UIView *clearView;
@end

// Defined in EspRenderer.mm & TouchAimbot.mm
namespace re_tempmail {
void read_ue4_actors(const MemoryReader& reader,
                     const Vec3& local_pos,
                     std::vector<PlayerEntity>& out_players,
                     std::vector<WorldItemEntity>& out_items);
bool find_best_aim_target(const ModConfig& cfg,
                          const MemoryReader& reader,
                          const std::vector<PlayerEntity>& players,
                          float screen_w,
                          float screen_h,
                          Vec2& out_target_2d);
void render_esp_and_menu(ModConfig& cfg,
                         const MemoryReader& reader,
                         float screen_w,
                         float screen_h,
                         const std::vector<PlayerEntity>& players,
                         const std::vector<WorldItemEntity>& items);
void step_touch_aimbot(const ModConfig& cfg,
                       float target_x,
                       float target_y,
                       float screen_w,
                       float screen_h,
                       double& touch_norm_x,
                       double& touch_norm_y);
}

// -----------------------------------------------------------------------------
// Global Runtime State
// -----------------------------------------------------------------------------
static re_tempmail::ModConfig g_config;
static re_tempmail::MemoryReader g_memory;
static re_tempmail::BreakpointSilentAim g_bp_aim;
static std::vector<re_tempmail::PlayerEntity> g_players;
static std::vector<re_tempmail::WorldItemEntity> g_items;
static double g_touch_norm_x = 0.75;
static double g_touch_norm_y = 0.50;
static BOOL g_device_locked = NO;

static void DarwinLockNotificationCallback(CFNotificationCenterRef center,
                                           void *observer,
                                           CFStringRef name,
                                           const void *object,
                                           CFDictionaryRef userInfo) {
    (void)center; (void)observer; (void)object; (void)userInfo;
    if (!name) return;
    if (CFStringCompare(name, CFSTR("com.apple.springboard.lockcomplete"), 0) == kCFCompareEqualTo) {
        g_device_locked = YES;
    } else if (CFStringCompare(name, CFSTR("com.apple.springboard.lockstate"), 0) == kCFCompareEqualTo) {
        g_device_locked = NO;
    } else if (CFStringCompare(name, CFSTR("com.apple.LaunchServices.ApplicationsChanged"), 0) == kCFCompareEqualTo) {
        // Reconstructed from PSNVHRBF::registerNotifications (0x100054c50..0x100054f10):
        // Terminate overlay if com.tempmail.ios was uninstalled
        Class wsCls = NSClassFromString(@"LSApplicationWorkspace");
        SEL defSel = NSSelectorFromString(@"defaultWorkspace");
        if (wsCls && [wsCls respondsToSelector:defSel]) {
            id ws = ((id (*)(id, SEL))objc_msgSend)(wsCls, defSel);
            NSArray *apps = [ws performSelector:NSSelectorFromString(@"allApplications")];
            BOOL found = NO;
            for (id app in apps) {
                NSString *bid = [app performSelector:NSSelectorFromString(@"applicationIdentifier")];
                if ([bid isEqualToString:@"com.tempmail.ios"]) {
                    found = YES;
                    break;
                }
            }
            if (!found && [[UIApplication sharedApplication] respondsToSelector:NSSelectorFromString(@"terminateWithSuccess")]) {
                [[UIApplication sharedApplication] performSelector:NSSelectorFromString(@"terminateWithSuccess")];
            }
        }
    }
}

// Reconstructed from GIAFNTHFSBTR::init (0x100053e08..0x10005445c):
// Installs UIEventFetcher onto CFRunLoopGetMain for daemon/overlay touch dispatch
static void SetupOverlayEventFetcher(UIApplication *app) {
    @try {
        id dispatcher = [app valueForKey:@"eventDispatcher"];
        if (dispatcher && [dispatcher respondsToSelector:NSSelectorFromString(@"_installEventRunLoopSources:")]) {
            ((void (*)(id, SEL, CFRunLoopRef))objc_msgSend)(
                dispatcher,
                NSSelectorFromString(@"_installEventRunLoopSources:"),
                CFRunLoopGetMain()
            );
        }
        Class fetcherCls = NSClassFromString(@"UIEventFetcher");
        if (fetcherCls) {
            id fetcher = [[fetcherCls alloc] init];
            if (dispatcher && [fetcher respondsToSelector:NSSelectorFromString(@"setEventFetcherSink:")]) {
                ((void (*)(id, SEL, id))objc_msgSend)(fetcher, NSSelectorFromString(@"setEventFetcherSink:"), dispatcher);
            }
            [app setValue:fetcher forKey:@"eventFetcher"];
        }
    } @catch (NSException *ex) {
        (void)ex;
    }
}

// -----------------------------------------------------------------------------
// OverlayWindow — Reconstructed from class VFJFNGHFS (0x100054a6c..0x100054b44)
// -----------------------------------------------------------------------------
@interface OverlayWindow : UIWindow
@property (nonatomic, assign) BOOL passThroughTouches;
@property (nonatomic, weak) UIView *interactiveButton;
@end

@implementation OverlayWindow

- (instancetype)initWithWindowScene:(UIWindowScene *)windowScene {
    self = [super initWithWindowScene:windowScene];
    if (self) {
        self.backgroundColor = [UIColor clearColor];
        self.opaque = NO;
        self.windowLevel = UIWindowLevelAlert + 100.0;
        self.passThroughTouches = YES;
    }
    return self;
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor clearColor];
        self.opaque = NO;
        self.windowLevel = UIWindowLevelAlert + 100.0;
        self.passThroughTouches = YES;
    }
    return self;
}

- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    UIView *hit = [super hitTest:point withEvent:event];
    if (g_config.menu_visible) {
        return hit;
    }
    if (self.interactiveButton) {
        CGPoint btnPt = [self convertPoint:point toView:self.interactiveButton];
        if ([self.interactiveButton pointInside:btnPt withEvent:event]) {
            return hit ?: self.interactiveButton;
        }
    }
    return nil;
}

@end

// -----------------------------------------------------------------------------
// MetalOverlayViewController — Reconstructed from LAFHTNFJTS (0x100095884..0x1000c1a44)
// -----------------------------------------------------------------------------
@interface MetalOverlayViewController : UIViewController <MTKViewDelegate>
@property (nonatomic, strong) MTKView *mtkView;
@property (nonatomic, strong) id<MTLDevice> device;
@property (nonatomic, strong) id<MTLCommandQueue> commandQueue;
@property (nonatomic, strong) id<MTLRenderPipelineState> pipelineState;
@end

@implementation MetalOverlayViewController

- (void)loadView {
    CGRect bounds = [UIScreen mainScreen].bounds;
    self.mtkView = [[MTKView alloc] initWithFrame:bounds];
    self.view = self.mtkView;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.device = MTLCreateSystemDefaultDevice();
    self.commandQueue = [self.device newCommandQueue];

    self.mtkView.device = self.device;
    self.mtkView.delegate = self;
    self.mtkView.clearColor = MTLClearColorMake(0.0, 0.0, 0.0, 0.0);
    self.mtkView.backgroundColor = [UIColor clearColor];
    self.mtkView.opaque = NO;
    self.mtkView.preferredFramesPerSecond = 60;

    // Embedded Metal shader source observed in __cfstring @ 0x100a8bf60
    NSString *shaderSrc = @
        "#include <metal_stdlib>\n"
        "using namespace metal;\n"
        "struct Uniforms { float4x4 projectionMatrix; };\n"
        "struct VertexIn {\n"
        "    float2 position  [[attribute(0)]];\n"
        "    float2 texCoords [[attribute(1)]];\n"
        "    uchar4 color     [[attribute(2)]];\n"
        "};\n"
        "struct VertexOut {\n"
        "    float4 position [[position]];\n"
        "    float2 texCoords;\n"
        "    float4 color;\n"
        "};\n"
        "vertex VertexOut vertex_main(VertexIn in [[stage_in]], constant Uniforms &u [[buffer(1)]]) {\n"
        "    VertexOut out;\n"
        "    out.position = u.projectionMatrix * float4(in.position, 0.0, 1.0);\n"
        "    out.texCoords = in.texCoords;\n"
        "    out.color = float4(in.color) / 255.0;\n"
        "    return out;\n"
        "}\n"
        "fragment float4 fragment_main(VertexOut in [[stage_in]], texture2d<float> tex [[texture(0)]]) {\n"
        "    constexpr sampler s(filter::linear);\n"
        "    return in.color * tex.sample(s, in.texCoords);\n"
        "}\n";

    NSError *err = nil;
    id<MTLLibrary> lib = [self.device newLibraryWithSource:shaderSrc options:nil error:&err];
    if (!lib) {
        NSLog(@"Error: failed to create Metal library: %@", err);
        return;
    }

    id<MTLFunction> vfn = [lib newFunctionWithName:@"vertex_main"];
    id<MTLFunction> ffn = [lib newFunctionWithName:@"fragment_main"];
    if (!vfn || !ffn) {
        NSLog(@"Error: failed to find Metal shader functions in library: %@", err);
        return;
    }

    MTLRenderPipelineDescriptor *desc = [[MTLRenderPipelineDescriptor alloc] init];
    desc.vertexFunction = vfn;
    desc.fragmentFunction = ffn;
    desc.colorAttachments[0].pixelFormat = self.mtkView.colorPixelFormat;
    desc.colorAttachments[0].blendingEnabled = YES;
    desc.colorAttachments[0].rgbBlendOperation = MTLBlendOperationAdd;
    desc.colorAttachments[0].alphaBlendOperation = MTLBlendOperationAdd;
    desc.colorAttachments[0].sourceRGBBlendFactor = MTLBlendFactorSourceAlpha;
    desc.colorAttachments[0].sourceAlphaBlendFactor = MTLBlendFactorSourceAlpha;
    desc.colorAttachments[0].destinationRGBBlendFactor = MTLBlendFactorOneMinusSourceAlpha;
    desc.colorAttachments[0].destinationAlphaBlendFactor = MTLBlendFactorOneMinusSourceAlpha;

    self.pipelineState = [self.device newRenderPipelineStateWithDescriptor:desc error:&err];
    if (!self.pipelineState) {
        NSLog(@"Error: failed to create Metal pipeline state: %@", err);
    }

#ifdef HAS_IMGUI
    IMGUI_CHECKVERSION();
    ImGui::CreateContext();
    ImGui::StyleColorsDark();
    ImGuiIO &io = ImGui::GetIO();
    io.DisplaySize = ImVec2(static_cast<float>(self.mtkView.bounds.size.width),
                            static_cast<float>(self.mtkView.bounds.size.height));
    ImGui_ImplMetal_Init(self.device);
#endif
}

- (void)updateIOWithTouchEvent:(UIEvent *)event {
#ifdef HAS_IMGUI
    UITouch *anyTouch = [[event allTouches] anyObject];
    if (!anyTouch) return;
    CGPoint touchLoc = [anyTouch locationInView:self.view];
    ImGuiIO &io = ImGui::GetIO();
    io.AddMousePosEvent(static_cast<float>(touchLoc.x), static_cast<float>(touchLoc.y));

    BOOL hasActiveTouch = NO;
    for (UITouch *touch in [event allTouches]) {
        if (touch.phase != UITouchPhaseEnded && touch.phase != UITouchPhaseCancelled) {
            hasActiveTouch = YES;
            break;
        }
    }
    io.AddMouseButtonEvent(0, hasActiveTouch);
#else
    (void)event;
#endif
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    (void)touches;
    [self updateIOWithTouchEvent:event];
}

- (void)touchesMoved:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    (void)touches;
    [self updateIOWithTouchEvent:event];
}

- (void)touchesCancelled:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    (void)touches;
    [self updateIOWithTouchEvent:event];
}

- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    (void)touches;
    [self updateIOWithTouchEvent:event];
}

- (void)mtkView:(MTKView *)view drawableSizeWillChange:(CGSize)size {
    (void)view; (void)size;
}

- (void)drawInMTKView:(MTKView *)view {
    if (g_device_locked) return;

    MTLRenderPassDescriptor *rpd = view.currentRenderPassDescriptor;
    id<CAMetalDrawable> drawable = view.currentDrawable;
    if (!rpd || !drawable) return;

    id<MTLCommandBuffer> cmdBuf = [self.commandQueue commandBuffer];
    id<MTLRenderCommandEncoder> enc = [cmdBuf renderCommandEncoderWithDescriptor:rpd];

    CGSize bounds = view.bounds.size;
#ifdef HAS_IMGUI
    ImGuiIO &io = ImGui::GetIO();
    io.DisplaySize = ImVec2(static_cast<float>(bounds.width), static_cast<float>(bounds.height));
    CGFloat scale = view.contentScaleFactor > 0.0 ? view.contentScaleFactor : 1.0;
    io.DisplayFramebufferScale = ImVec2(static_cast<float>(scale), static_cast<float>(scale));
    ImGui_ImplMetal_NewFrame(rpd);
    ImGui::NewFrame();
#endif

    re_tempmail::render_esp_and_menu(
        g_config,
        g_memory,
        static_cast<float>(bounds.width),
        static_cast<float>(bounds.height),
        g_players,
        g_items
    );

#ifdef HAS_IMGUI
    ImGui::Render();
    ImGui_ImplMetal_RenderDrawData(ImGui::GetDrawData(), cmdBuf, enc);
#endif

    [enc endEncoding];
    [cmdBuf presentDrawable:drawable];
    [cmdBuf commit];
}

@end

// -----------------------------------------------------------------------------
// FloatingControlViewController — Reconstructed from PSNVHRBF (0x100054b48..0x100055e74)
// -----------------------------------------------------------------------------
@interface FloatingControlViewController : UIViewController
@property (nonatomic, strong) SecureContainerView *secureContainer;
@property (nonatomic, strong) MetalOverlayViewController *metalVC;
@property (nonatomic, strong) UIButton *floatingButton;
@property (nonatomic, strong) NSTimer *loopTimer;
@end

@interface FloatingControlViewController ()
@property (nonatomic, strong) UIView *nativeMenuView;
@property (nonatomic, strong) UISegmentedControl *tabSegment;
@property (nonatomic, strong) UIScrollView *tabScroll;
@end

@implementation FloatingControlViewController

- (instancetype)init {
    self = [super init];
    if (self) {
        [self registerNotifications];
    }
    return self;
}

- (void)dealloc {
    [self stopLoopTimer];
    CFNotificationCenterRemoveEveryObserver(CFNotificationCenterGetDarwinNotifyCenter(), (__bridge const void *)self);
}

- (void)registerNotifications {
    CFNotificationCenterRef center = CFNotificationCenterGetDarwinNotifyCenter();
    CFNotificationCenterAddObserver(
        center,
        (__bridge const void *)self,
        DarwinLockNotificationCallback,
        CFSTR("com.apple.LaunchServices.ApplicationsChanged"),
        NULL,
        CFNotificationSuspensionBehaviorDeliverImmediately
    );
    CFNotificationCenterAddObserver(
        center,
        (__bridge const void *)self,
        DarwinLockNotificationCallback,
        CFSTR("com.apple.springboard.lockcomplete"),
        NULL,
        CFNotificationSuspensionBehaviorDeliverImmediately
    );
    CFNotificationCenterAddObserver(
        center,
        (__bridge const void *)self,
        DarwinLockNotificationCallback,
        CFSTR("com.apple.springboard.lockstate"),
        NULL,
        CFNotificationSuspensionBehaviorDeliverImmediately
    );
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor clearColor];

    self.secureContainer = [[SecureContainerView alloc] initWithFrame:self.view.bounds];
    self.secureContainer.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [self.view addSubview:self.secureContainer];

    self.metalVC = [[MetalOverlayViewController alloc] init];
    [self addChildViewController:self.metalVC];
    self.metalVC.view.frame = self.secureContainer.bounds;
    [self.secureContainer addSubview:self.metalVC.view];
    [self.metalVC didMoveToParentViewController:self];

    self.floatingButton = [UIButton buttonWithType:UIButtonTypeCustom];
    self.floatingButton.frame = CGRectMake(24.0, 120.0, 46.0, 46.0);
    self.floatingButton.layer.cornerRadius = 23.0;
    self.floatingButton.layer.borderWidth = 1.5;
    self.floatingButton.layer.borderColor = [UIColor colorWithRed:0.2 green:0.9 blue:0.5 alpha:0.9].CGColor;
    self.floatingButton.backgroundColor = [UIColor colorWithWhite:0.08 alpha:0.82];
    if (@available(iOS 13.0, *)) {
        UIImage *icon = [UIImage systemImageNamed:@"scope"];
        [self.floatingButton setImage:icon forState:UIControlStateNormal];
        self.floatingButton.tintColor = [UIColor whiteColor];
    } else {
        [self.floatingButton setTitle:@"TM" forState:UIControlStateNormal];
        [self.floatingButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    }
    [self.floatingButton addTarget:self action:@selector(toggleImGuiView) forControlEvents:UIControlEventTouchUpInside];

    UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(_handleFloatingIconDrag:)];
    [self.floatingButton addGestureRecognizer:pan];
    [self.secureContainer addSubview:self.floatingButton];

    [self buildNativeMenuFallback];
    [self resetLoopTimer];
}

- (void)buildNativeMenuFallback {
#ifndef HAS_IMGUI
    CGFloat w = MIN(self.view.bounds.size.width - 40.0, 420.0);
    CGFloat h = 340.0;
    self.nativeMenuView = [[UIView alloc] initWithFrame:CGRectMake((self.view.bounds.size.width - w) * 0.5,
                                                                   (self.view.bounds.size.height - h) * 0.5,
                                                                   w, h)];
    self.nativeMenuView.backgroundColor = [UIColor colorWithWhite:0.08 alpha:0.94];
    self.nativeMenuView.layer.cornerRadius = 12.0;
    self.nativeMenuView.layer.borderWidth = 1.0;
    self.nativeMenuView.layer.borderColor = [UIColor colorWithWhite:0.3 alpha:0.6].CGColor;
    self.nativeMenuView.hidden = YES;

    UILabel *hdr = [[UILabel alloc] initWithFrame:CGRectMake(14, 10, w - 60, 24)];
    hdr.text = @"ANUBIS | PUBG Mobile 4.7.0";
    hdr.textColor = [UIColor whiteColor];
    hdr.font = [UIFont boldSystemFontOfSize:15.0];
    [self.nativeMenuView addSubview:hdr];

    UIButton *closeBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    closeBtn.frame = CGRectMake(w - 40, 6, 32, 32);
    [closeBtn setTitle:@"X" forState:UIControlStateNormal];
    [closeBtn setTitleColor:[UIColor lightGrayColor] forState:UIControlStateNormal];
    [closeBtn addTarget:self action:@selector(toggleImGuiView) forControlEvents:UIControlEventTouchUpInside];
    [self.nativeMenuView addSubview:closeBtn];

    self.tabSegment = [[UISegmentedControl alloc] initWithItems:@[@"VisualsTab", @"AimbotTab", @"MemoryTab", @"SettingsTab"]];
    self.tabSegment.frame = CGRectMake(12, 42, w - 24, 30);
    self.tabSegment.selectedSegmentIndex = 0;
    [self.tabSegment addTarget:self action:@selector(reloadNativeMenuTab) forControlEvents:UIControlEventValueChanged];
    [self.nativeMenuView addSubview:self.tabSegment];

    self.tabScroll = [[UIScrollView alloc] initWithFrame:CGRectMake(12, 82, w - 24, h - 94)];
    [self.nativeMenuView addSubview:self.tabScroll];

    [self.secureContainer addSubview:self.nativeMenuView];
    [self reloadNativeMenuTab];
#endif
}

- (void)reloadNativeMenuTab {
#ifndef HAS_IMGUI
    for (UIView *sub in self.tabScroll.subviews) {
        [sub removeFromSuperview];
    }
    CGFloat w = self.tabScroll.bounds.size.width;
    __block CGFloat y = 4.0;
    auto addRow = ^(NSString *title, BOOL val, NSInteger tag) {
        UILabel *lbl = [[UILabel alloc] initWithFrame:CGRectMake(4, y, w - 64, 30)];
        lbl.text = title;
        lbl.textColor = [UIColor whiteColor];
        lbl.font = [UIFont systemFontOfSize:13.0];
        [self.tabScroll addSubview:lbl];

        UISwitch *sw = [[UISwitch alloc] initWithFrame:CGRectMake(w - 56, y, 51, 31)];
        sw.on = val;
        sw.tag = tag;
        [sw addTarget:self action:@selector(onNativeSwitchChanged:) forControlEvents:UIControlEventValueChanged];
        [self.tabScroll addSubview:sw];
        y += 38.0;
    };

    NSInteger tab = self.tabSegment.selectedSegmentIndex;
    if (tab == 0) {
        addRow(@"Player Box", g_config.playerbox, 101);
        addRow(@"Player Bone", g_config.playerbone, 102);
        addRow(@"Player Line", g_config.playerline, 103);
        addRow(@"Player Health", g_config.playerhealth, 104);
        addRow(@"Player Distance", g_config.playerdistance, 105);
        addRow(@"Vehicles", g_config.drawvehicles, 106);
        addRow(@"On Screen Pointer Radar", g_config.triangleradar, 107);
        addRow(@"Ray Tracing Visibility", g_config.ray_tracing_visibility, 108);
    } else if (tab == 1) {
        addRow(@"Enable Aimbot", g_config.enableaimbot, 201);
        addRow(@"Breakpoint Silent Aim", g_config.breakpoint_silent_aim, 202);
        addRow(@"Prediction", g_config.aimprediction, 203);
        addRow(@"Recoil Compensation", g_config.recoilcomp, 204);
        addRow(@"Auto lock", g_config.autolock, 205);
        addRow(@"Skip Knocked Enemies", g_config.skipknocked, 206);
        addRow(@"Draw FOV as Circle", g_config.aimcircle, 207);
    } else if (tab == 2) {
        addRow(@"Remove Weapon Camera Shake", g_config.nocamshake, 301);
        addRow(@"Bolt Action Sniper to Auto", g_config.autosnipermem, 302);
        addRow(@"Unlock Max Graphics Settings", g_config.maxgraphics, 303);
        addRow(@"Unlock Max Frame Rate", g_config.unlock_max_fps, 304);
        addRow(@"Camera Perspective", g_config.ipadview, 305);
    } else {
        addRow(@"Anti Screenshot", g_config.antiscreenshot, 401);
        addRow(@"Overlay Framerate", g_config.overlayfps, 402);
        addRow(@"Text Shadow", g_config.textborder, 403);
        addRow(@"Disable ESP", g_config.disableesp, 404);
    }
    self.tabScroll.contentSize = CGSizeMake(w, y + 8.0);
#endif
}

- (void)onNativeSwitchChanged:(UISwitch *)sw {
    switch (sw.tag) {
        case 101: g_config.playerbox = sw.on; break;
        case 102: g_config.playerbone = sw.on; break;
        case 103: g_config.playerline = sw.on; break;
        case 104: g_config.playerhealth = sw.on; break;
        case 105: g_config.playerdistance = sw.on; break;
        case 106: g_config.drawvehicles = sw.on; break;
        case 107: g_config.triangleradar = sw.on; break;
        case 108: g_config.ray_tracing_visibility = sw.on; break;
        case 201: g_config.enableaimbot = sw.on; break;
        case 202: g_config.breakpoint_silent_aim = sw.on; break;
        case 203: g_config.aimprediction = sw.on; break;
        case 204: g_config.recoilcomp = sw.on; break;
        case 205: g_config.autolock = sw.on; break;
        case 206: g_config.skipknocked = sw.on; break;
        case 207: g_config.aimcircle = sw.on; break;
        case 301: g_config.nocamshake = sw.on; break;
        case 302: g_config.autosnipermem = sw.on; break;
        case 303: g_config.maxgraphics = sw.on; break;
        case 304: g_config.unlock_max_fps = sw.on; break;
        case 305: g_config.ipadview = sw.on; break;
        case 401: g_config.antiscreenshot = sw.on; break;
        case 402: g_config.overlayfps = sw.on; break;
        case 403: g_config.textborder = sw.on; break;
        case 404: g_config.disableesp = sw.on; break;
        default: break;
    }
}

- (BOOL)canBecomeFirstResponder {
    return YES;
}

- (void)toggleImGuiView {
    g_config.menu_visible = !g_config.menu_visible;
    self.metalVC.view.userInteractionEnabled = g_config.menu_visible;
    if (self.nativeMenuView) {
        self.nativeMenuView.hidden = !g_config.menu_visible;
    }
}

- (void)_handleFloatingIconDrag:(UIPanGestureRecognizer *)pan {
    UIView *target = pan.view;
    UIView *superview = target.superview;
    CGPoint delta = [pan translationInView:superview];
    target.center = CGPointMake(target.center.x + delta.x, target.center.y + delta.y);
    [pan setTranslation:CGPointZero inView:superview];
    if (pan.state == UIGestureRecognizerStateEnded) {
        [self _clampFloatingIconToScreen];
    }
}

- (void)_clampFloatingIconToScreen {
    CGRect bounds = self.view.bounds;
    CGPoint c = self.floatingButton.center;
    CGFloat half = self.floatingButton.bounds.size.width * 0.5;
    if (c.x < half) c.x = half;
    if (c.x > bounds.size.width - half) c.x = bounds.size.width - half;
    if (c.y < half) c.y = half;
    if (c.y > bounds.size.height - half) c.y = bounds.size.height - half;
    self.floatingButton.center = c;
}

- (void)resetLoopTimer {
    [self stopLoopTimer];
    self.loopTimer = [NSTimer scheduledTimerWithTimeInterval:1.0 / 60.0
                                                      target:self
                                                    selector:@selector(uselessel)
                                                    userInfo:nil
                                                     repeats:YES];
}

- (void)stopLoopTimer {
    [self.loopTimer invalidate];
    self.loopTimer = nil;
}

- (void)uselessel {
    if (g_device_locked) return;
    if (!g_memory.is_attached()) {
        g_memory.attach_pubgm();
        return;
    }

    re_tempmail::Vec3 local_pos{};
    re_tempmail::read_ue4_actors(g_memory, local_pos, g_players, g_items);

    CGSize bounds = [UIScreen mainScreen].bounds.size;
    re_tempmail::Vec2 target_2d{};
    if (re_tempmail::find_best_aim_target(
            g_config,
            g_memory,
            g_players,
            static_cast<float>(bounds.width),
            static_cast<float>(bounds.height),
            target_2d)) {
        if (g_config.breakpoint_silent_aim && g_bp_aim.is_installed()) {
            float dx = target_2d.x - static_cast<float>(bounds.width) * 0.5f;
            float dy = target_2d.y - static_cast<float>(bounds.height) * 0.5f;
            g_bp_aim.set_aim_angles(dy, dx);
        } else {
            re_tempmail::step_touch_aimbot(
                g_config,
                target_2d.x,
                target_2d.y,
                static_cast<float>(bounds.width),
                static_cast<float>(bounds.height),
                g_touch_norm_x,
                g_touch_norm_y
            );
        }
    }
}

@end

// -----------------------------------------------------------------------------
// Host Bridge — Hosted inside DeltaForceTool with KernelKrw backend
// -----------------------------------------------------------------------------
#import "PubgmOverlayBridge.h"

static OverlayWindow *g_overlay_window = nil;
static FloatingControlViewController *g_overlay_root_vc = nil;

extern "C" bool PubgmOverlayStart(void) {
    if (g_overlay_window != nil) {
        g_config.menu_visible = true;
        g_overlay_window.hidden = NO;
        return true;
    }

    g_memory.init_symbols();
    g_config.menu_visible = true;

    UIWindowScene *activeScene = nil;
    for (UIScene *scene in [UIApplication sharedApplication].connectedScenes) {
        if ([scene isKindOfClass:[UIWindowScene class]]) {
            UIWindowScene *ws = (UIWindowScene *)scene;
            if (ws.activationState == UISceneActivationStateForegroundActive) {
                activeScene = ws;
                break;
            }
            if (!activeScene) {
                activeScene = ws;
            }
        }
    }

    OverlayWindow *win = nil;
    if (activeScene) {
        win = [[OverlayWindow alloc] initWithWindowScene:activeScene];
        win.frame = activeScene.coordinateSpace.bounds;
    } else {
        win = [[OverlayWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
    }

    FloatingControlViewController *rootVC = [[FloatingControlViewController alloc] init];
    win.rootViewController = rootVC;
    [win makeKeyAndVisible];
    win.interactiveButton = rootVC.floatingButton;
    rootVC.metalVC.view.userInteractionEnabled = g_config.menu_visible;

    g_memory.attach_pubgm();

    Class sbsHostCls = NSClassFromString(@"SBSAccessibilityWindowHostingController");
    SEL regSel = NSSelectorFromString(@"registerWindowWithContextID:atLevel:");
    if (sbsHostCls && [sbsHostCls instancesRespondToSelector:regSel]) {
        id hostCtrl = [[sbsHostCls alloc] init];
        uint32_t ctxId = 0;
        if ([win respondsToSelector:@selector(_contextId)]) {
            ctxId = ((uint32_t (*)(id, SEL))objc_msgSend)(win, @selector(_contextId));
        }
        ((void (*)(id, SEL, uint32_t, double))objc_msgSend)(hostCtrl, regSel, ctxId, 100000.0);
    }

    g_overlay_root_vc = rootVC;
    g_overlay_window = win;
    return true;
}

extern "C" void PubgmOverlayStop(void) {
    if (g_overlay_root_vc) {
        [g_overlay_root_vc stopLoopTimer];
    }
    g_bp_aim.uninstall();
    g_memory.detach();
    if (g_overlay_window) {
        g_overlay_window.hidden = YES;
        g_overlay_window.rootViewController = nil;
        g_overlay_window = nil;
    }
    g_overlay_root_vc = nil;
}

extern "C" bool PubgmOverlayIsRunning(void) {
    return g_overlay_window != nil;
}

extern "C" bool PubgmOverlayIsAttached(void) {
    return g_memory.is_attached();
}

extern "C" int32_t PubgmOverlayTargetPid(void) {
    return static_cast<int32_t>(g_memory.pid());
}

extern "C" int32_t PubgmOverlayBackendCode(void) {
    return static_cast<int32_t>(g_memory.backend());
}

extern "C" uint64_t PubgmOverlayModuleBase(void) {
    return static_cast<uint64_t>(g_memory.module_base());
}
