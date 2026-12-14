part of 'navigation_paths.dart';

abstract class AppLinkRouter {
  static String? _pending;
  static String? _awaitingAuth;
  static bool _authShown = false;
  static String? _opened;
  static DateTime? _openedAt;
  static bool _attached = false;
  static bool Function() _isAuthorized = () => true;

  static final Map<String, String> _aliases = {
    '/prayer-times': AppNavPath.travel.travelPrayerTimes.path,
  };

  static final Set<String> _authFlow = {
    AppNavPath.more.authPage.name,
    AppNavPath.more.authPhonePage.name,
    AppNavPath.more.authVerification.name,
    AppNavPath.more.changeLang.name,
    AppNavPath.more.selectLangPage.name,
  };

  static void init({required bool Function() isAuthorized}) {
    _isAuthorized = isAuthorized;
    WidgetsBinding.instance.addObserver(_PlatformLinkObserver());
    _pending ??= locationOf(
      Uri.tryParse(WidgetsBinding.instance.platformDispatcher.defaultRouteName),
    );
    _attach();
  }

  static void open(String? link) => _open(link, fromPlatform: false);

  static void openPlatformLink(String? link) => _open(link, fromPlatform: true);

  static void openPush(Map<String, dynamic> data) =>
      openPlatformLink(pushLink(data));

  static String pushLink(Map<String, dynamic> data) {
    final deeplink = parseString(data['deeplink']?.toString())?.trim() ?? '';
    if (deeplink.isNotEmpty) return deeplink;

    final action = PushAction.values.firstOrNullWhere(
      (e) => e.value == data['action'],
    );
    final contentId = parseInt(data['contentId']?.toString());
    final url = parseString(data['url']?.toString())?.trim() ?? '';

    return switch (action) {
      PushAction.openContent when contentId != null => _location(
        AppNavPath.travel.travelDetail,
        {'contentId': '$contentId'},
      ),
      PushAction.openWebview when url.isNotEmpty => _location(
        AppNavPath.more.webViewPage,
        {'actionUrl': url},
      ),
      _ => AppNavPath.travel.notifications.path,
    };
  }

  static void _open(String? link, {required bool fromPlatform}) {
    final trimmed = link?.trim();
    if (trimmed == null || trimmed.isEmpty) return;

    final target = locationOf(Uri.tryParse(trimmed)) ?? trimmed;
    if (fromPlatform && _isRepeat(target)) return;

    _pending = target;
    _flush(immediate: !fromPlatform);
  }

  static String? locationOf(Uri? uri) {
    if (uri == null) return null;

    final path = switch (uri.scheme) {
      '' when uri.path.startsWith('/') => uri.path,
      AppLinks.scheme =>
        uri.host.isEmpty ? uri.path : '/${uri.host}${uri.path}',
      'http' || 'https' when AppLinks.isInternalHost(uri.host) => uri.path,
      _ => '',
    };

    if (path.isEmpty || path == '/') return null;

    final trimmed = path.endsWith('/')
        ? path.substring(0, path.length - 1)
        : path;
    final routePath = _aliases[trimmed] ?? trimmed;
    final regionId = _regionIdOf(routePath, uri);
    if (regionId != null) {
      return _location(AppNavPath.travel.travelHome, {'regionId': '$regionId'});
    }
    return uri.hasQuery ? '$routePath?${uri.query}' : routePath;
  }

  static int? _regionIdOf(String path, Uri uri) {
    final segments = path.split('/').where((e) => e.isNotEmpty).toList();
    if (segments.length == 2 && segments.first == 'region') {
      return parseInt(segments.last);
    }
    if (path != AppNavPath.travel.travelDetail.path) return null;
    if (uri.queryParameters.containsKey('contentId')) return null;
    return parseInt(uri.queryParameters['regionId']);
  }

  static String shareLink(
    AppNavPath navPath, {
    Map<String, String> queryParameters = const {},
  }) {
    return Uri.parse('${AppLinks.base}${navPath.path}')
        .replace(
          queryParameters: queryParameters.isEmpty ? null : queryParameters,
        )
        .toString();
  }

  static String _location(AppNavPath navPath, Map<String, String> query) =>
      Uri(path: navPath.path, queryParameters: query).toString();

  static void _attach() {
    if (_attached) return;

    final context = appRootNavigatorKey.currentContext;
    if (context == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _attach());
      return;
    }

    _attached = true;
    GoRouter.of(context).routerDelegate.addListener(_flush);
    _flush();
  }

  static void _flush({bool immediate = false}) {
    final context = appRootNavigatorKey.currentContext;
    if (context == null) return;

    final router = GoRouter.of(context);
    if (router.routerDelegate.currentConfiguration.isEmpty) return;

    _resumeAfterAuth(router);
    if (!_isReady(router)) return;

    final location = _pending;
    if (location == null) return;

    _pending = null;
    if (immediate) {
      _navigate(location);
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _navigate(location));
  }

  static void _resumeAfterAuth(GoRouter router) {
    final location = _awaitingAuth;
    if (location == null) return;

    if (_isAuthorized()) {
      _awaitingAuth = null;
      _pending ??= location;
      return;
    }

    final inAuthFlow = _authFlow.contains(router.state.name);
    if (inAuthFlow) {
      _authShown = true;
      return;
    }
    if (_authShown) _awaitingAuth = null;
  }

  static bool _isRepeat(String location) {
    final openedAt = _openedAt;
    if (_opened != location || openedAt == null) return false;

    return DateTime.now().difference(openedAt) < const Duration(seconds: 3);
  }

  static void _navigate(String location) {
    final context = appRootNavigatorKey.currentContext;
    if (context == null) return;

    _opened = location;
    _openedAt = DateTime.now();

    final uri = location.startsWith('/') ? Uri.tryParse(location) : null;
    if (uri == null) {
      context.more.openUrl(location);
      return;
    }

    final match = GoRouter.of(context).configuration.findMatch(uri);
    if (!_isAuthorized() && _requiresAuth(match, uri)) {
      _awaitingAuth = location;
      _authShown = false;
    }
    if (!match.isError && match.matches.first is ShellRouteMatch) {
      context.go(location);
      return;
    }
    context.push(location);
  }

  static bool _requiresAuth(RouteMatchList match, Uri uri) {
    if (parseBool(uri.queryParameters['authRequired']) ?? false) return true;
    if (match.isError) return false;

    final route = match.routes.whereType<GoRoute>().lastOrNull;
    return AppNavPath.byName(route?.name)?.authRequired ?? false;
  }

  static bool _isReady(GoRouter router) {
    final name = router.state.name;
    if (_authFlow.contains(name)) return false;
    return !AppNavPath.root.values.any((navPath) => navPath.name == name);
  }
}

class _PlatformLinkObserver extends WidgetsBindingObserver {
  @override
  Future<bool> didPushRouteInformation(RouteInformation routeInformation) {
    final uri = routeInformation.uri;
    if (uri.scheme.isEmpty || AppLinkRouter.locationOf(uri) == null) {
      return Future.value(false);
    }

    AppLinkRouter.openPlatformLink(uri.toString());
    return Future.value(true);
  }
}
