part of '../navigation_paths.dart';

class _FeatureMoreNavPath {
  const _FeatureMoreNavPath();

  AppNavPath get moreHome =>
      _NavPathImpl(name: 'feature_more_home', path: '/shellMore');

  // AppNavPath get profilePage => _NavPathImpl(
  //   name: 'feature_more_profile_page',
  //   path: '/feature/more/profile',
  // );

  AppNavPath get selectLangPage => _NavPathImpl(
    name: 'feature_more_select_lang_page',
    path: '/feature/selectLang',
  );

  AppNavPath get emergencyContacts => _NavPathImpl(
    name: 'feature_more_emergency_contacts',
    path: '/emergencyContacts',
  );

  AppNavPath get webViewPage =>
      _NavPathImpl(name: 'feature_more_web_view_page', path: '/webViewPage');

  AppNavPath get pdfPreViewPage => _NavPathImpl(
    name: 'feature_more_pdf_pre_view_page',
    path: '/pdfPreViewPage',
  );

  AppNavPath get changeLang =>
      _NavPathImpl(name: "feature_more_change_lang", path: "/changeLang");

  AppNavPath get changeTheme =>
      _NavPathImpl(name: "feature_more_change_theme", path: "/changeTheme");

  AppNavPath get aboutApp =>
      _NavPathImpl(name: "feature_more_about_app", path: "/aboutApp");

  AppNavPath get editProfile =>
      _NavPathImpl(name: "feature_more_edit_profile", path: "/editProfile");

  AppNavPath get securityPage =>
      _NavPathImpl(name: "feature_more_security_page", path: "/securityPage");

  AppNavPath get devicesPage =>
      _NavPathImpl(name: "feature_more_devices_page", path: "/devicesPage");

  AppNavPath get aboutUsInfoPage => _NavPathImpl(
    name: "feature_more_about_us_info_page",
    path: "/aboutUsInfoPage",
  );

  AppNavPath get authPage =>
      _NavPathImpl(name: "feature_more_auth_page", path: "/authPage");

  AppNavPath get authPhonePage => _NavPathImpl(
    name: "feature_more_auth_phone_page",
    path: "/authPhonePage",
  );

  AppNavPath get authVerification => _NavPathImpl(
    name: 'feature_more_auth_verification',
    path: '/authVerification',
  );

  AppNavPath get pinCodePage =>
      _NavPathImpl(name: "feature_more_pin_code_page", path: "/pinCodePage");

  AppNavPath get checkPin =>
      _NavPathImpl(name: "feature_more_check_pin", path: "/checkPin");

  AppNavPath get coinMarket => _NavPathImpl(
    name: "feature_more_coin_market",
    path: "/coinMarket",
    authRequired: true,
  );

  AppNavPath get coinProduct => _NavPathImpl(
    name: "feature_more_coin_product",
    path: "/coinProduct",
    authRequired: true,
  );

  AppNavPath get coinOrders => _NavPathImpl(
    name: "feature_more_coin_orders",
    path: "/coinOrders",
    authRequired: true,
  );

  AppNavPath get coinOrderDetail => _NavPathImpl(
    name: "feature_more_coin_order_detail",
    path: "/coinOrderDetail",
    authRequired: true,
  );

  AppNavPath get coinHistory => _NavPathImpl(
    name: "feature_more_coin_history",
    path: "/coinHistory",
    authRequired: true,
  );

  AppNavPath get forceUpdate =>
      _NavPathImpl(name: "feature_more_force_update", path: "/forceUpdate");

  List<AppNavPath> get values => [
    moreHome,
    selectLangPage,
    emergencyContacts,
    webViewPage,
    pdfPreViewPage,
    changeLang,
    changeTheme,
    aboutApp,
    editProfile,
    securityPage,
    devicesPage,
    aboutUsInfoPage,
    authPage,
    authPhonePage,
    authVerification,
    pinCodePage,
    checkPin,
    forceUpdate,
    coinMarket,
    coinProduct,
    coinOrders,
    coinOrderDetail,
    coinHistory,
  ];
}
