import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter/foundation.dart';
import 'package:shared/shared.dart';

part 'home_bloc.freezed.dart';

part 'home_bloc_event.dart';

part 'home_bloc_state.dart';

 Region? selectedRegion;
 List<Region> globalRegions = [];
@injectable
class HomeBloc extends Bloc<HomeBlocEvent, HomeBlocState> {
  final Repository _repository;
  final AppStatusChangeListeners _appLocaleChangeListener;
  final SecurityStorage _securityStorage;
  HomeBlocDataState dataState = HomeBlocState.dataState() as HomeBlocDataState;
  StreamSubscription? _streamSubscription;
  StreamSubscription? _prayersSubscription;
  StreamSubscription? _iqAirSubscription;
  int? _requestedRegionId;

  HomeBloc(Repository rp, AppStatusChangeListeners chl,this._securityStorage)
      : _repository = rp,
        _appLocaleChangeListener = chl,
        super(HomeBlocState.loading()) {
    on<_HomeBlocInitialEvent>((event, emit) async {
      emit(dataState);
      add(HomeBlocEvent.checkPermission());

      _initialListens();
    });
    on<_LoadDataEvent>(_loadDataEvent);
    on<_ChangeRegion>(_changeRegion);
    on<_LoadContentsEvent>(_loadContentsEvent);
    on<_CheckPermissionEvent>(_checkPermissionEvent);
    on<_LoadPayerTimes>(_loadPrayerTimes);
    on<_LoadWeatherEvent>(_loadWeatherEvent);
    on<_LoadServicesEvent>(_loadServicesEvent);
    on<_LoadCitiesEvent>(_loadCitiesEvent);
    on<_LoadBannersEvent>(_loadBannersEvent);
    on<_LoadHomeBackgroundEvent>(_loadHomeBackgroundEvent);
    on<_LoadHotelsEvent>(_loadHotelsEvent);
    on<_LoadEventsEvent>(_loadEventsEvent);
    on<_LoadAirQualityEvent>(_loadAirQualityEvent);
  }

  static const int _hotelsCategoryId = 5;
  static const int _eventsCategoryId = 7;

  void _initialListens() {
    _streamSubscription?.cancel();
    _streamSubscription =
        _appLocaleChangeListener.refreshListener.listen((event,) {
          add(HomeBlocEvent.loadDataEvent());
        });
    _prayersSubscription?.cancel();
    _prayersSubscription = _appLocaleChangeListener
        .prayersToggleListenChangeListener
        .listen((value) {
      if (value) {
        add(HomeBlocEvent.loadPrayerTimes());
      } else {
        dataState = dataState.copyWith(prayerTimes: null);
        if (state is HomeBlocDataState) {
          emit(dataState);
        }
      }
    });
    _iqAirSubscription?.cancel();
    _iqAirSubscription =
        _appLocaleChangeListener.iqAirToggleListenChangeListener.listen((
      value,
    ) {
      if (value) {
        add(HomeBlocEvent.loadAirQuality());
      } else {
        dataState = dataState.copyWith(airQuality: null);
        if (state is HomeBlocDataState) {
          emit(dataState);
        }
      }
    });
  }

  Future<void> _checkPermissionEvent(_CheckPermissionEvent event,
      Emitter<HomeBlocState> emit,) async {
    add(HomeBlocEvent.loadDataEvent());
    try {
      final position = await LocationManager().getCurrentLocation();
      if (position != null) {
        add(HomeBlocEvent.loadAirQuality());
      }
    } catch (_) {}
  }

  Future<void> _loadDataEvent(_LoadDataEvent event,
      Emitter<HomeBlocState> emit,) async {
    debugPrint("HomeBlock 1");
    if (event.isRefresh) {
      emit(dataState.copyWith(isRefreshing: true));
    } else {
      debugPrint("HomeBlock 2");
      dataState = HomeBlocDataState();
      emit(dataState);
    }
    await _loadCategoriesAndRegions(emit);
    add(HomeBlocEvent.loadPrayerTimes());
    add(HomeBlocEvent.loadServices());
    add(HomeBlocEvent.loadCities());
    add(HomeBlocEvent.loadBanners());
    add(HomeBlocEvent.loadHomeBackground());
    add(HomeBlocEvent.loadHotels());
    add(HomeBlocEvent.loadEvents());
    add(HomeBlocEvent.loadAirQuality());
  }

  Future<void> _loadCitiesEvent(
    _LoadCitiesEvent event,
    Emitter<HomeBlocState> emit,
  ) async {
    try {
      final result = await _repository.loadCities();
      dataState = dataState.copyWith(
        cities: result.items,
        citiesWeekend: result.weekend,
      );
      if (state is HomeBlocDataState) {
        emit(dataState);
      }
    } catch (_) {}
  }

  Future<void> _loadBannersEvent(
    _LoadBannersEvent event,
    Emitter<HomeBlocState> emit,
  ) async {
    try {
      final banners = await _repository.loadBanners();
      dataState = dataState.copyWith(banners: banners);
      if (state is HomeBlocDataState) {
        emit(dataState);
      }
    } catch (_) {}
  }

  Future<void> _loadHomeBackgroundEvent(
    _LoadHomeBackgroundEvent event,
    Emitter<HomeBlocState> emit,
  ) async {
    try {
      final backgroundImage = await _repository.loadHomeBackground();
      dataState = dataState.copyWith(
        backgroundImage: backgroundImage,
        loadingBackground: false,
      );
    } catch (_) {
      dataState = dataState.copyWith(loadingBackground: false);
    }
    if (state is HomeBlocDataState) {
      emit(dataState);
    }
  }

  Future<void> _loadHotelsEvent(
    _LoadHotelsEvent event,
    Emitter<HomeBlocState> emit,
  ) async {
    try {
      final hotels = await _repository.loadContentsByCategory(
        categoryId: _hotelsCategoryId,
        page: 1,
        pageSize: 20,
      );
      dataState = dataState.copyWith(hotels: hotels);
      if (state is HomeBlocDataState) {
        emit(dataState);
      }
    } catch (_) {}
  }

  Future<void> _loadEventsEvent(
    _LoadEventsEvent event,
    Emitter<HomeBlocState> emit,
  ) async {
    try {
      final events = await _repository.loadContentsByCategory(
        categoryId: _eventsCategoryId,
        page: 1,
        pageSize: 50,
      );
      dataState = dataState.copyWith(events: events);
      if (state is HomeBlocDataState) {
        emit(dataState);
      }
    } catch (_) {}
  }

  Future<void> _loadAirQualityEvent(
    _LoadAirQualityEvent event,
    Emitter<HomeBlocState> emit,
  ) async {
    if (!_securityStorage.isShowIqAirWidget()) {
      if (dataState.airQuality != null) {
        dataState = dataState.copyWith(airQuality: null);
        if (state is HomeBlocDataState) {
          emit(dataState);
        }
      }
      return;
    }

    try {
      final airQuality = await _loadAirQualityForSelectedRegion();
      if (airQuality == null) return;
      dataState = dataState.copyWith(airQuality: airQuality);
      if (state is HomeBlocDataState) {
        emit(dataState);
      }
    } catch (_) {}
  }

  Future<AirQuality?> _loadAirQualityForSelectedRegion() async {
    final regionId = dataState.selectedRegion?.id;
    if (regionId != null) {
      try {
        return await _repository.loadAirQualityByRegion(regionId: regionId);
      } catch (_) {}
    }
    final position = LocationManager().getCurrentPosition();
    if (position == null) return null;
    return _repository.loadAirQuality(
      lat: position.latitude,
      lon: position.longitude,
    );
  }

  Future<void> _loadServicesEvent(
    _LoadServicesEvent event,
    Emitter<HomeBlocState> emit,
  ) async {
    try {
      final catalogServices = await _repository.getCatalogV3(
        page: 1,
        pageSize: 6,
      );
      dataState = dataState.copyWith(
        catalogServices: catalogServices,
        loadingServices: false,
      );
    } catch (_) {
      dataState = dataState.copyWith(loadingServices: false);
    }
    if (state is HomeBlocDataState) {
      emit(dataState);
    }
  }

  Future<void> _loadContentsEvent(_LoadContentsEvent event,
      Emitter<HomeBlocState> emit,) async {
    try {
      final regionId = dataState.selectedRegion?.id;
      final contentFuture = await _repository
          .loadContents(regionId: regionId);

      dataState = dataState.copyWith(
        contents: contentFuture,
        loadingContents: false,
        isRefreshing: false,
      );
      emit(dataState);
    } catch (e) {
      dataState = dataState.copyWith(
        loadingContents: false,
        isRefreshing: false,
      );
      emit(dataState.copyWith(loadingContents: false));
    }
  }
  Future<void> _loadWeatherEvent(_LoadWeatherEvent event,
      Emitter<HomeBlocState> emit,) async {

    try{
      final regionId = dataState.selectedRegion?.id;
      if (regionId == null) return;
      final weatherFuture = await _repository.loadWeather(regionId: regionId);
      dataState = dataState.copyWith(
        temperature: weatherFuture,
      );
      if(state is HomeBlocDataState) {
        emit(dataState);
      }

    }catch(_){}

  }

  void _changeRegion(_ChangeRegion event, Emitter<HomeBlocState> emit) {
    _requestedRegionId = event.regionId;
    final region = dataState.regions.firstOrNullWhere(
      (e) => e.id == event.regionId,
    );
    if (region == null) return;
    _requestedRegionId = null;
    selectedRegion = region;
    dataState = dataState.copyWith(
      selectedRegion:selectedRegion,
      loadingContents: true,
    );
    emit(dataState);
    add(HomeBlocEvent.loadContents());
    add(HomeBlocEvent.loadWeather());
    add(HomeBlocEvent.loadAirQuality());
  }

  Future<void> _loadCategoriesAndRegions(Emitter<HomeBlocState> e) async {
    try {
      debugPrint("HomeBlock 3");
      final result = await Future.wait([
        _repository.loadRegions(),
        _repository.loadCategories(),
        _repository.getServices(),
      ]);
      final regions = result[0] as List<Region>;
      final categories = result[1] as List<Categories>;
      final services = result[2] as List<ServiceAction>;
      globalRegions=regions;
      selectedRegion =
          regions.firstOrNullWhere((e) => e.id == _requestedRegionId) ??
          regions.firstOrNull;
      _requestedRegionId = null;
      dataState = dataState.copyWith(
        regions: regions,
        selectedRegion: selectedRegion,
        categories: categories,
        services: services,
      );
      if (state is HomeBlocDataState) {
        e(dataState);
      }
      add(HomeBlocEvent.loadContents());
      add(HomeBlocEvent.loadWeather());
    } catch (e) {
      debugPrint("HomeBlock 4");
      emit(HomeBlocState.errorState());
    }
  }

  Future<void> _loadPrayerTimes(
    _LoadPayerTimes event,
    Emitter<HomeBlocState> emit,
  ) async {
    if (!_securityStorage.isShowPrayerTimes()) {
      if (dataState.prayerTimes != null) {
        dataState = dataState.copyWith(prayerTimes: null);
        if (state is HomeBlocDataState) {
          emit(dataState);
        }
      }
      return;
    }

    try {
      final prayerTimes = await _repository.loadPrayerTimes(
        locationId: _securityStorage.getPrayerLocationId(),
      );
      dataState = dataState.copyWith(prayerTimes: prayerTimes);
      if (state is HomeBlocDataState) {
        emit(dataState);
      }
    } catch (_) {}
  }

    @override
    Future<void> close() {
      _streamSubscription?.cancel();
      _prayersSubscription?.cancel();
      _iqAirSubscription?.cancel();
      debugPrint("homeBLocClose");
      return super.close();
    }
  }
