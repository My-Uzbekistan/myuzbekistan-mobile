//@GeneratedMicroModule;MorePackageModule;package:more/src/di/injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:domain/domain.dart' as _i494;
import 'package:injectable/injectable.dart' as _i526;
import 'package:more/src/core/nearby_places/nearby_places_service.dart'
    as _i102;
import 'package:more/src/core/settings_bloc/app_settings_bloc.dart' as _i830;
import 'package:more/src/pages/auth/auth_phone/bloc/auth_phone_bloc.dart'
    as _i396;
import 'package:more/src/pages/auth/bloc/auth_bloc.dart' as _i221;
import 'package:more/src/pages/coin/coin_history/bloc/coin_history_bloc.dart'
    as _i824;
import 'package:more/src/pages/coin/coin_market/bloc/coin_market_bloc.dart'
    as _i242;
import 'package:more/src/pages/coin/coin_order_detail/bloc/coin_order_detail_bloc.dart'
    as _i307;
import 'package:more/src/pages/coin/coin_orders/bloc/coin_orders_bloc.dart'
    as _i128;
import 'package:more/src/pages/coin/coin_product/bloc/coin_product_bloc.dart'
    as _i649;
import 'package:more/src/pages/devices/bloc/devices_bloc.dart' as _i286;
import 'package:more/src/pages/edit_profile/bloc/edit_profile_bloc.dart'
    as _i782;
import 'package:more/src/pages/pin/check_pin/bloc/check_pin_bloc.dart' as _i578;
import 'package:more/src/pages/pin/pin_code_bloc/pincode_bloc.dart' as _i977;
import 'package:more/src/pages/pin/utils.dart' as _i201;
import 'package:more/src/pages/profile_page/bloc/profile_bloc.dart' as _i119;
import 'package:more/src/pages/shell_more/bloc/more_bloc.dart' as _i507;

class MorePackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.lazySingleton<_i102.NearbyPlacesService>(() => _i102.NearbyPlacesService(
          gh<_i494.DevicesRepository>(),
          gh<_i494.Repository>(),
          gh<_i494.SecurityStorage>(),
          gh<_i494.AppPreference>(),
        ));
    gh.factory<_i201.BiometricUtils>(() => _i201.BiometricUtilsProvider());
    gh.factory<_i507.MoreBloc>(() => _i507.MoreBloc(
          gh<_i494.SecurityStorage>(),
          rp: gh<_i494.Repository>(),
          appStatusChangeListeners: gh<_i494.AppStatusChangeListeners>(),
          premiumRepository: gh<_i494.PremiumRepository>(),
          devicesRepository: gh<_i494.DevicesRepository>(),
          refresh: gh<_i494.AppRefreshListener>(),
        ));
    gh.factory<_i286.DevicesBloc>(() => _i286.DevicesBloc(
          gh<_i494.DevicesRepository>(),
          gh<_i494.AppRefreshListener>(),
        ));
    gh.factory<_i242.CoinMarketBloc>(() => _i242.CoinMarketBloc(
          gh<_i494.CoinRepository>(),
          gh<_i494.CoinCubit>(),
          gh<_i494.AppRefreshListener>(),
        ));
    gh.factory<_i782.EditProfileBloc>(() => _i782.EditProfileBloc(
          gh<_i494.Repository>(),
          gh<_i494.AppStatusChangeListeners>(),
        ));
    gh.factory<_i830.AppSettingsBloc>(
        () => _i830.AppSettingsBloc(gh<_i494.AppPreference>()));
    gh.factory<_i649.CoinProductBloc>(() => _i649.CoinProductBloc(
          gh<_i494.CoinRepository>(),
          gh<_i494.CoinCubit>(),
          gh<_i494.AppRefreshListener>(),
          gh<_i494.AppStatusChangeListeners>(),
        ));
    gh.factory<_i824.CoinHistoryBloc>(
        () => _i824.CoinHistoryBloc(gh<_i494.CoinRepository>()));
    gh.factory<_i307.CoinOrderDetailBloc>(
        () => _i307.CoinOrderDetailBloc(gh<_i494.CoinRepository>()));
    gh.factory<_i128.CoinOrdersBloc>(
        () => _i128.CoinOrdersBloc(gh<_i494.CoinRepository>()));
    gh.factory<_i119.ProfileBloc>(() => _i119.ProfileBloc(
          gh<_i494.SecurityStorage>(),
          gh<_i494.AppStatusChangeListeners>(),
          gh<_i494.Repository>(),
          gh<_i494.PremiumRepository>(),
          gh<_i494.AppRefreshListener>(),
        ));
    gh.factory<_i977.PinCodeBloc>(() => _i977.PinCodeBloc(
          gh<_i494.Repository>(),
          gh<_i494.SecurityStorage>(),
          gh<_i494.AppStatusChangeListeners>(),
        ));
    gh.factory<_i221.AuthBlock>(() => _i221.AuthBlock(
          gh<_i494.Repository>(),
          gh<_i494.SecurityStorage>(),
          gh<_i494.AppStatusChangeListeners>(),
        ));
    gh.factory<_i396.AuthPhoneBloc>(
        () => _i396.AuthPhoneBloc(gh<_i494.Repository>()));
    gh.factory<_i578.CheckPinCodeBloc>(() => _i578.CheckPinCodeBloc(
          gh<_i494.Repository>(),
          gh<_i494.SecurityStorage>(),
          gh<_i201.BiometricUtils>(),
        ));
  }
}
