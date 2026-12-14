part of '../navigation_paths.dart';

class FeatureMoreNavExtension {
  final BuildContext _context;

  FeatureMoreNavExtension(BuildContext context) : _context = context;

  // //Extra is ProfileBloc
  // void pushProfilePage({Object? extra}) {
  //   _context.pushType(AppNavPath.more.profilePage, extra: extra);
  // }

  void pushChangeLanguagePage() {
    _context.pushType(AppNavPath.more.changeLang);
  }

  void pushChangeThemePage() {
    _context.pushType(AppNavPath.more.changeTheme);
  }

  void pushEditProfilePage() {
    _context.pushType(AppNavPath.more.editProfile);
  }

  void pushSecurityPage() {
    _context.pushType(AppNavPath.more.securityPage);
  }

  Future<T?> pushDevicesPage<T>() {
    return _context.pushType<T>(AppNavPath.more.devicesPage);
  }

  void pushAuthPage() {
    _context.pushType(
      AppNavPath.more.authPage,
      queryParameters: {"slideAlign": "vertical"},
    );
  }

  void pushEmergencyContactsPage() {
    _context.pushType(AppNavPath.more.emergencyContacts);
  }

  Future<T?> pushCreatePinCodePage<T>() {
    return _context.pushType<T>(
      AppNavPath.more.pinCodePage,
      queryParameters: {"changePin": "false"},
    );
  }

  Future<T?> pushChangePinCodePage<T>() {
    return _context.pushType<T>(
      AppNavPath.more.pinCodePage,
      queryParameters: {"changePin": "true"},
    );
  }

  void pushWebViewPage({
    required String actionUrl,
    bool? authRequired = false,
  }) {
    _context.pushType(
      AppNavPath.more.webViewPage,
      queryParameters: {
        "actionUrl": actionUrl,
        "authRequired": authRequired.toString(),
      },
    );
  }

  Future<void> openUrl(String url, {bool authRequired = false}) async {
    final trimmed = url.trim();
    if (trimmed.isEmpty) return;

    final uri = Uri.tryParse(trimmed);
    final isWebPage =
        uri != null && (uri.scheme == "http" || uri.scheme == "https");
    if (!isWebPage) {
      await LauncherUtils.urlLauncher(
        trimmed,
        mode: LaunchMode.externalApplication,
      );
      return;
    }

    pushWebViewPage(actionUrl: trimmed, authRequired: authRequired);
  }

  void pushPdfViewPage({String? pdfUrl}) {
    _context.pushType(
      AppNavPath.more.pdfPreViewPage,
      queryParameters: {"pdfUrl": pdfUrl},
    );
  }

  void pushCoinMarketPage() {
    _context.pushType(AppNavPath.more.coinMarket);
  }

  Future<T?> pushCoinProductPage<T>({required int productId}) {
    return _context.pushType<T>(
      AppNavPath.more.coinProduct,
      queryParameters: {"productId": "$productId"},
    );
  }

  void pushCoinOrdersPage() {
    _context.pushType(AppNavPath.more.coinOrders);
  }

  void pushCoinOrderDetailPage({required int orderId, CoinOrder? order}) {
    _context.pushType(
      AppNavPath.more.coinOrderDetail,
      queryParameters: {"orderId": "$orderId"},
      extra: order,
    );
  }

  void pushCoinHistoryPage() {
    _context.pushType(AppNavPath.more.coinHistory);
  }
}
