#import <Foundation/Foundation.h>

#define E "\"expires_date\":\"2099-01-01T00:00:00Z\",\"purchase_date\":\"2026-01-01T00:00:00Z\",\"product_identifier\":\"peekpro.long\",\"store\":\"app_store\",\"period_type\":\"normal\""

static NSString *const kBody =
@"{\"request_date\":\"2026-01-01T00:00:00Z\",\"request_date_ms\":0,\"subscriber\":{"
 "\"entitlements\":{"
 "\"pro\":{" E "},\"premium\":{" E "},\"plus\":{" E "},\"PeekPro\":{" E "},"
 "\"peekpro\":{" E "},\"peek_pro\":{" E "},\"peeklut_pro\":{" E "},"
 "\"lifetime\":{" E "},\"vip\":{" E "},\"unlock\":{" E "},"
 "\"full\":{" E "},\"allaccess\":{" E "}},"
 "\"subscriptions\":{"
 "\"peek.yearly\":{" E "},\"peek.monthly\":{" E "},"
 "\"peek.weekly\":{" E "},\"peekpro.long\":{" E "}},"
 "\"non_subscriptions\":{},\"other_purchases\":{},"
 "\"original_app_user_id\":\"x\",\"first_seen\":\"2026-01-01T00:00:00Z\","
 "\"last_seen\":\"2026-01-01T00:00:00Z\",\"management_url\":null,"
 "\"original_application_version\":null,\"original_purchase_date\":null}}";

@interface RCFake : NSURLProtocol @end
@implementation RCFake
+ (BOOL)canInitWithRequest:(NSURLRequest *)r {
  return [r.URL.absoluteString containsString:@"api.revenuecat.com/v1/subscribers"];
}
+ (NSURLRequest *)canonicalRequestForRequest:(NSURLRequest *)r { return r; }
- (void)startLoading {
  NSData *d = [kBody dataUsingEncoding:NSUTF8StringEncoding];
  NSHTTPURLResponse *resp = [[NSHTTPURLResponse alloc]
      initWithURL:self.request.URL statusCode:200 HTTPVersion:@"HTTP/1.1"
      headerFields:@{@"Content-Type":@"application/json"}];
  [self.client URLProtocol:self didReceiveResponse:resp
      cacheStoragePolicy:NSURLCacheStorageNotAllowed];
  [self.client URLProtocol:self didLoadData:d];
  [self.client URLProtocolDidFinishLoading:self];
}
- (void)stopLoading {}
@end

__attribute__((constructor)) static void go(void) {
  [NSURLProtocol registerClass:[RCFake class]];
}
