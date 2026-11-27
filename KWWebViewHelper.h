#import <Foundation/Foundation.h>
#import <WebKit/WebKit.h>

@interface KWWebViewHelper : NSObject <WKNavigationDelegate>

@property (nonatomic, copy) void (^pythonCallback)(NSString *);

// We'll use this instead of callbacks
@property (nonatomic, strong) NSString *lastURL;

- (void)runJS:(WKWebView *)webview
       script:(NSString *)script;

@end
