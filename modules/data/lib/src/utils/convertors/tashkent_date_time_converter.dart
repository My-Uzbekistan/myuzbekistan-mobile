import 'package:shared/shared.dart';

class TashkentDateTimeConverter implements JsonConverter<DateTime?, String?> {
  const TashkentDateTimeConverter();

  @override
  DateTime? fromJson(String? json) {
    if (json == null) return null;
    final parsed = DateTime.tryParse(json);
    if (parsed == null) return null;
    final utc = parsed.toUtc().add(const Duration(hours: 5));
    return DateTime(
      utc.year,
      utc.month,
      utc.day,
      utc.hour,
      utc.minute,
      utc.second,
    );
  }

  @override
  String? toJson(DateTime? object) => object?.toIso8601String();
}
