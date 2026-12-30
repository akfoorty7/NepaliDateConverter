import 'package:flutter_test/flutter_test.dart';
import 'package:nepalidateconverter/date_conversion.dart';

void main() {
  // AD -> BS pairs, cross-checked with the Python nepali-datetime package.
  const knownDates = {
    '1943-04-14': '2000-01-01',
    '2000-01-01': '2056-09-17',
    '2023-04-14': '2080-01-01',
    '2024-02-29': '2080-11-17',
    '2024-04-12': '2080-12-30',
    '2024-04-13': '2081-01-01',
  };

  knownDates.forEach((ad, bs) {
    test('$ad AD is $bs BS', () {
      expect(adToBs(ad), bs);
      expect(bsToAd(bs), ad);
    });
  });

  test('accepts single-digit months and days', () {
    expect(adToBs('2024-4-13'), '2081-01-01');
    expect(bsToAd('2081-1-1'), '2024-04-13');
  });

  for (final input in ['', '2', '2024-', '2024-04', 'abc', '2024/04/13']) {
    test('rejects incomplete or malformed input "$input"', () {
      expect(adToBs(input), isNull);
      expect(bsToAd(input), isNull);
    });
  }

  test('rejects dates that do not exist', () {
    expect(adToBs('2023-02-29'), isNull);
    expect(adToBs('2024-13-01'), isNull);
    expect(bsToAd('2081-13-01'), isNull);
    expect(bsToAd('2081-01-33'), isNull);
    // Chaitra 2080 has 30 days.
    expect(bsToAd('2080-12-31'), isNull);
  });
}
