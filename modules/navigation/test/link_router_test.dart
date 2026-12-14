import 'package:flutter_test/flutter_test.dart';
import 'package:navigation/navigation.dart';

void main() {
  test('ichki host web havolasi route location ga aylanadi', () {
    expect(
      AppLinkRouter.locationOf(
        Uri.parse('https://myuz.uz/market/product?productId=123'),
      ),
      '/market/product?productId=123',
    );
    expect(
      AppLinkRouter.locationOf(
        Uri.parse('https://www.myuzb.uz/detail?contentId=1828'),
      ),
      '/detail?contentId=1828',
    );
    expect(
      AppLinkRouter.locationOf(Uri.parse('https://myuz.uz/pay/1')),
      '/pay/1',
    );
  });

  test('myuz sxemasi ham bir xil location beradi', () {
    expect(
      AppLinkRouter.locationOf(Uri.parse('myuz://city?cityId=5')),
      '/city?cityId=5',
    );
    expect(
      AppLinkRouter.locationOf(Uri.parse('myuz:///city?cityId=5')),
      '/city?cityId=5',
    );
  });

  test('oxiridagi slash olib tashlanadi', () {
    expect(
      AppLinkRouter.locationOf(
        Uri.parse('https://myuz.uz/detail/?contentId=1828'),
      ),
      '/detail?contentId=1828',
    );
  });

  test('ichki yo\'l o\'zgarmaydi', () {
    expect(
      AppLinkRouter.locationOf(Uri.parse('/museum/detail?museumId=abc')),
      '/museum/detail?museumId=abc',
    );
  });

  test('tashqi va bo\'sh havolalar null', () {
    expect(AppLinkRouter.locationOf(null), isNull);
    expect(AppLinkRouter.locationOf(Uri.parse('https://evil.com/detail')), isNull);
    expect(AppLinkRouter.locationOf(Uri.parse('https://myuz.uz')), isNull);
    expect(AppLinkRouter.locationOf(Uri.parse('https://myuz.uz/')), isNull);
    expect(AppLinkRouter.locationOf(Uri.parse('tel:+998901234567')), isNull);
    expect(AppLinkRouter.locationOf(Uri.parse('google.com')), isNull);
  });

  test('shareLink ichki host bilan yig\'iladi', () {
    expect(
      AppLinkRouter.shareLink(
        AppNavPath.travel.travelDetail,
        queryParameters: {'contentId': '1828'},
      ),
      'https://myuz.uz/detail?contentId=1828',
    );
  });

  test('auth talab qiladigan route lar belgilangan', () {
    expect(AppNavPath.market.marketOrders.authRequired, isTrue);
    expect(AppNavPath.finance.financePayment.authRequired, isTrue);
    expect(AppNavPath.travel.travelDetail.authRequired, isFalse);
    expect(
      AppNavPath.byName(AppNavPath.market.marketOrderDetail.name)?.authRequired,
      isTrue,
    );
  });

  test('push spec havolalari route location ga aylanadi', () {
    expect(
      AppLinkRouter.locationOf(Uri.parse('https://myuzb.uz/prayer-times')),
      '/prayer_times',
    );
    expect(
      AppLinkRouter.locationOf(Uri.parse('https://myuzb.uz/region/7')),
      '/notifications',
    );
    expect(
      AppLinkRouter.locationOf(Uri.parse('https://myuzb.uz/detail?regionId=7')),
      '/notifications',
    );
    expect(
      AppLinkRouter.locationOf(Uri.parse('https://myuzb.uz/detail?contentId=abc')),
      '/notifications',
    );
    expect(
      AppLinkRouter.locationOf(Uri.parse('https://myuzb.uz/detail?contentId=12')),
      '/detail?contentId=12',
    );
    expect(
      AppLinkRouter.locationOf(
        Uri.parse('https://myuzb.uz/notifications?notificationId=9'),
      ),
      '/notifications?notificationId=9',
    );
    expect(
      AppLinkRouter.locationOf(
        Uri.parse(
          'https://myuzb.uz/webViewPage?title=MENU&actionUrl=https%3A%2F%2Fmenuuzbekistan.uz%2Frestaurant%2Fplov-house%3Flang%3Duz',
        ),
      ),
      '/webViewPage?title=MENU&actionUrl=https%3A%2F%2Fmenuuzbekistan.uz%2Frestaurant%2Fplov-house%3Flang%3Duz',
    );
  });

  test('push data dan havola tanlanadi', () {
    expect(
      AppLinkRouter.pushLink({
        'type': 'nearby',
        'action': 'open_content',
        'contentId': '123',
        'deeplink': 'https://myuzb.uz/detail?contentId=123',
      }),
      'https://myuzb.uz/detail?contentId=123',
    );
    expect(
      AppLinkRouter.pushLink({'action': 'open_content', 'contentId': '123'}),
      '/detail?contentId=123',
    );
    final webview = Uri.parse(
      AppLinkRouter.pushLink({
        'action': 'open_webview',
        'url': 'https://menuuzbekistan.uz/restaurant/plov-house?lang=uz',
      }),
    );
    expect(webview.path, '/webViewPage');
    expect(
      webview.queryParameters['actionUrl'],
      'https://menuuzbekistan.uz/restaurant/plov-house?lang=uz',
    );
    expect(AppLinkRouter.pushLink({'type': 'news'}), '/notifications');
    expect(
      AppLinkRouter.pushLink({'action': 'open_content', 'contentId': 'null'}),
      '/notifications',
    );
  });
}
