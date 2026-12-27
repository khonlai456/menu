#import "LWSAuth.h"
#import <UIKit/UIKit.h>

@interface LWSReportTicket : NSObject
@property (nonatomic, copy) NSString *reason;
@property (nonatomic, copy) NSString *subtitle;
@property (nonatomic, copy) NSString *timeText;
@property (nonatomic, copy) NSString *accountText;
@property (nonatomic, copy) NSString *fileStateText;
@property (nonatomic, strong) NSDate *sortTime;
@end

@implementation LWSReportTicket
@end

@interface LWSPassthroughWindow : UIWindow
@property (nonatomic, weak) UIView *interactiveView;
@end

@implementation LWSPassthroughWindow
- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    UIView *hit = [super hitTest:point withEvent:event];
    if (!self.interactiveView) return nil;
    if ([hit isDescendantOfView:self.interactiveView]) {
        return hit;
    }
    return nil;
}
@end

@interface LWSCheckToDetailViewController : UIViewController <UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, copy) NSArray<LWSReportTicket *> *tickets;
@end

@implementation LWSCheckToDetailViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"CheckTo Details";
    self.view.backgroundColor = UIColor.systemBackgroundColor;
    self.navigationItem.leftBarButtonItem = [[UIBarButtonItem alloc] initWithTitle:@"Back" style:UIBarButtonItemStylePlain target:self action:@selector(backTapped)];

    self.tableView = [[UITableView alloc] initWithFrame:self.view.bounds style:UITableViewStyleInsetGrouped];
    self.tableView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    self.tableView.dataSource = self;
    self.tableView.delegate = self;
    [self.view addSubview:self.tableView];
}

- (void)backTapped {
    [self dismissViewControllerAnimated:YES completion:nil];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return (NSInteger)self.tickets.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"LWSDetailTicketCell"]
        ?: [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:@"LWSDetailTicketCell"];
    LWSReportTicket *t = self.tickets[(NSUInteger)indexPath.row];
    cell.textLabel.text = t.reason ?: @"Ticket";
    cell.detailTextLabel.text = [NSString stringWithFormat:@"%@ · %@", t.accountText ?: @"-", t.timeText ?: @"-"];
    return cell;
}

@end

@interface LWSCheckToViewController : UIViewController <UIDocumentPickerDelegate>
@property (nonatomic, strong) UILabel *countLabel;
@property (nonatomic, strong) UILabel *statusHintLabel;
@property (nonatomic, copy) NSArray<LWSReportTicket *> *tickets;
@property (nonatomic, copy, nullable) void (^onClose)(void);
@end

@implementation LWSCheckToViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupUI];
    [self reloadTickets];
}

- (void)setupUI {
    self.view.backgroundColor = [UIColor colorWithWhite:0.08 alpha:0.96];
    UIStackView *stack = [[UIStackView alloc] init];
    stack.axis = UILayoutConstraintAxisVertical;
    stack.spacing = 12;
    stack.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:stack];

    [NSLayoutConstraint activateConstraints:@[
        [stack.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor constant:24],
        [stack.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:20],
        [stack.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-20]
    ]];

    self.countLabel = [[UILabel alloc] init];
    self.countLabel.textColor = UIColor.whiteColor;
    self.countLabel.font = [UIFont boldSystemFontOfSize:18];
    [stack addArrangedSubview:self.countLabel];

    self.statusHintLabel = [[UILabel alloc] init];
    self.statusHintLabel.textColor = UIColor.lightGrayColor;
    self.statusHintLabel.font = [UIFont systemFontOfSize:13];
    self.statusHintLabel.numberOfLines = 0;
    [stack addArrangedSubview:self.statusHintLabel];

    UIButton *detailBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    [detailBtn setTitle:@"Open Details" forState:UIControlStateNormal];
    [detailBtn addTarget:self action:@selector(openDetailTapped) forControlEvents:UIControlEventTouchUpInside];
    [stack addArrangedSubview:detailBtn];

    UIButton *closeBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    [closeBtn setTitle:@"Close" forState:UIControlStateNormal];
    [closeBtn addTarget:self action:@selector(closeTapped) forControlEvents:UIControlEventTouchUpInside];
    [stack addArrangedSubview:closeBtn];
}

- (void)reloadTickets {
    self.tickets = @[];
    self.countLabel.text = [NSString stringWithFormat:@"Reports: %lu", (unsigned long)self.tickets.count];
    self.statusHintLabel.text = [NSString stringWithFormat:@"Target: %@", LWSGetCurrentTargetBundleId()];
}

- (void)openDetailTapped {
    LWSCheckToDetailViewController *detail = [[LWSCheckToDetailViewController alloc] init];
    detail.tickets = self.tickets;
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:detail];
    [self presentViewController:nav animated:YES completion:nil];
}

- (void)closeTapped {
    [self dismissViewControllerAnimated:YES completion:self.onClose];
}

@end

@interface LWSCheckToHostVC : UIViewController
@property (nonatomic, strong) UIStackView *pillStack;
@property (nonatomic, strong) UIButton *pillButton;
@property (nonatomic, strong) UIButton *serverButton;
@property (nonatomic, strong) NSTimer *pollTimer;
@end

@implementation LWSCheckToHostVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;

    self.pillStack = [[UIStackView alloc] init];
    self.pillStack.axis = UILayoutConstraintAxisHorizontal;
    self.pillStack.spacing = 6;
    self.pillStack.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.pillStack];

    [NSLayoutConstraint activateConstraints:@[
        [self.pillStack.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor constant:8],
        [self.pillStack.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-12]
    ]];

    self.serverButton = [UIButton buttonWithType:UIButtonTypeSystem];
    self.serverButton.backgroundColor = [UIColor colorWithWhite:0.12 alpha:0.88];
    [self.serverButton setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    self.serverButton.layer.cornerRadius = 14;
    self.serverButton.contentEdgeInsets = UIEdgeInsetsMake(5, 10, 5, 10);
    [self.serverButton addTarget:self action:@selector(openServerPicker) forControlEvents:UIControlEventTouchUpInside];
    [self.pillStack addArrangedSubview:self.serverButton];

    self.pillButton = [UIButton buttonWithType:UIButtonTypeSystem];
    self.pillButton.backgroundColor = [UIColor colorWithWhite:0.12 alpha:0.88];
    [self.pillButton setTitleColor:UIColor.systemGreenColor forState:UIControlStateNormal];
    [self.pillButton setTitle:@"CheckTo" forState:UIControlStateNormal];
    self.pillButton.layer.cornerRadius = 14;
    self.pillButton.contentEdgeInsets = UIEdgeInsetsMake(5, 10, 5, 10);
    [self.pillButton addTarget:self action:@selector(openCheckTo) forControlEvents:UIControlEventTouchUpInside];
    [self.pillStack addArrangedSubview:self.pillButton];

    [self updateServerPillTitle];
}

- (void)updateServerPillTitle {
    [self.serverButton setTitle:LWSGetCurrentTargetShortTag() forState:UIControlStateNormal];
}

- (void)openServerPicker {
    UIAlertController *sheet = [UIAlertController alertControllerWithTitle:@"Select Server" message:nil preferredStyle:UIAlertControllerStyleActionSheet];
    NSArray<NSArray<NSString *> *> *servers = @[
        @[@"com.garena.game.kgvn", @"VN - Liên Quân"],
        @[@"com.garena.game.kgth", @"TH - RoV"],
        @[@"com.garena.game.kgtw", @"TW - AoV"],
        @[@"com.garena.game.kgtw1", @"TW1 - AoV"],
        @[@"com.garena.game.kgid", @"ID - AoV"]
    ];
    for (NSArray<NSString *> *item in servers) {
        [sheet addAction:[UIAlertAction actionWithTitle:item[1] style:UIAlertActionStyleDefault handler:^(__unused UIAlertAction *action) {
            LWSSetTargetOverride(item[0].UTF8String, item[1].UTF8String);
            [self updateServerPillTitle];
        }]];
    }
    [sheet addAction:[UIAlertAction actionWithTitle:@"Cancel" style:UIAlertActionStyleCancel handler:nil]];
    [self presentViewController:sheet animated:YES completion:nil];
}

- (void)openCheckTo {
    LWSCheckToViewController *vc = [[LWSCheckToViewController alloc] init];
    [self presentViewController:vc animated:YES completion:nil];
}

@end

static LWSPassthroughWindow *gOverlayWindow = nil;

void LWSAttachCheckToOverlay(void) {
    dispatch_async(dispatch_get_main_queue(), ^{
        if (gOverlayWindow) return;
        UIWindowScene *activeScene = nil;
        for (UIScene *s in UIApplication.sharedApplication.connectedScenes) {
            if (s.activationState == UISceneActivationStateForegroundActive && [s isKindOfClass:UIWindowScene.class]) {
                activeScene = (UIWindowScene *)s;
                break;
            }
        }
        LWSPassthroughWindow *win = activeScene
            ? [[LWSPassthroughWindow alloc] initWithWindowScene:activeScene]
            : [[LWSPassthroughWindow alloc] initWithFrame:UIScreen.mainScreen.bounds];
        LWSCheckToHostVC *host = [[LWSCheckToHostVC alloc] init];
        win.rootViewController = host;
        win.interactiveView = host.pillStack;
        win.windowLevel = UIWindowLevelAlert + 5;
        win.hidden = NO;
        gOverlayWindow = win;
    });
}
