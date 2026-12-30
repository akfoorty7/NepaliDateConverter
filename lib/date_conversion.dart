import 'package:nepali_utils/nepali_utils.dart';

final RegExp _datePattern = RegExp(r'^(\d{4})-(\d{1,2})-(\d{1,2})$');

/// Converts a Gregorian (AD) date written as `YYYY-MM-DD` to Bikram Sambat.
///
/// Returns `null` if [input] is incomplete, is not a real date, or is outside
/// the range supported by `nepali_utils`.
String? adToBs(String input) {
  final parts = _parseParts(input);
  if (parts == null) return null;
  final (year, month, day) = parts;

  // DateTime rolls invalid dates over (30 Feb becomes 1 or 2 Mar).
  final ad = DateTime(year, month, day);
  if (ad.year != year || ad.month != month || ad.day != day) return null;

  try {
    final bs = ad.toNepaliDateTime();
    return _format(bs.year, bs.month, bs.day);
  } catch (_) {
    return null;
  }
}

/// Converts a Bikram Sambat (BS) date written as `YYYY-MM-DD` to Gregorian.
///
/// Returns `null` if [input] is incomplete, is not a real date, or is outside
/// the range supported by `nepali_utils`.
String? bsToAd(String input) {
  final parts = _parseParts(input);
  if (parts == null) return null;
  final (year, month, day) = parts;
  if (month < 1 || month > 12 || day < 1 || day > 32) return null;

  try {
    final ad = NepaliDateTime(year, month, day).toDateTime();
    // BS month lengths vary by year, so convert back to check the day exists.
    final check = ad.toNepaliDateTime();
    if (check.year != year || check.month != month || check.day != day) {
      return null;
    }
    return _format(ad.year, ad.month, ad.day);
  } catch (_) {
    return null;
  }
}

(int, int, int)? _parseParts(String input) {
  final match = _datePattern.firstMatch(input.trim());
  if (match == null) return null;
  return (
    int.parse(match.group(1)!),
    int.parse(match.group(2)!),
    int.parse(match.group(3)!),
  );
}

String _format(int year, int month, int day) =>
    '${year.toString().padLeft(4, '0')}-'
    '${month.toString().padLeft(2, '0')}-'
    '${day.toString().padLeft(2, '0')}';
