//
//  KWWebViewHelper.m
//

#import "KWWebViewHelper.h"

@implementation KWWebViewHelper

#pragma mark - JavaScript

- (void)runJS:(WKWebView *)webview
       script:(NSString *)script
{
    NSLog(@"========== RUNNING JS ==========");

    [webview evaluateJavaScript:script
              completionHandler:^(id result, NSError *error)
    {
        if (error)
        {
            NSLog(@"❌ JS ERROR:");
            NSLog(@"%@", error);
        }
        else
        {
            NSLog(@"✅ JS OK");

            if (result)
                NSLog(@"Result: %@", result);
            else
                NSLog(@"Result: <none>");
        }
    }];
}

#pragma mark - Navigation

- (void)webView:(WKWebView *)webView
decidePolicyForNavigationAction:(WKNavigationAction *)navigationAction
decisionHandler:(void (^)(WKNavigationActionPolicy))decisionHandler
{
    NSURL *url = navigationAction.request.URL;

    NSLog(@"NAV: %@", url.absoluteString);

    if ([[url scheme] isEqualToString:@"schedulara"])
    {
        NSLog(@"**********************");
        NSLog(@"Captured %@", url.absoluteString);
        NSLog(@"**********************");

        self.lastURL = url.absoluteString;

        decisionHandler(WKNavigationActionPolicyCancel);
        return;
    }

    decisionHandler(WKNavigationActionPolicyAllow);
}

@end
