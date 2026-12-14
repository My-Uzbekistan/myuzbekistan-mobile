import 'package:shared/shared.dart';

import '../../models/app_exception.dart';
import '../models/coin_error_code.dart';

extension CoinErrorExtension on Object {
  AppException? get _appException {
    final error = this;
    if (error is AppException) return error;
    if (error is DioException && error.error is AppException) {
      return error.error as AppException;
    }
    return null;
  }

  CoinErrorCode? get coinErrorCode {
    final code = _appException?.code;
    if (code == null) return null;
    return CoinErrorCode.values.firstOrNullWhere((e) => e.value == code);
  }

  String? get coinErrorMessage {
    final message = _appException?.message;
    return message == null || message.isEmpty ? null : message;
  }

  bool get isUnauthorized {
    final error = this;
    return error is DioException && error.response?.statusCode == 401;
  }
}
