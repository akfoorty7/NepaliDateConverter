# Nepali Date Converter

A small Flutter app that converts dates between the Gregorian (AD) and Bikram
Sambat (BS) calendars. Conversion is done by the
[nepali_utils](https://pub.dev/packages/nepali_utils) package.

## Example

| AD         | BS         |
| ---------- | ---------- |
| 2023-04-14 | 2080-01-01 |
| 2024-04-13 | 2081-01-01 |

Enter dates as `YYYY-MM-DD`. Incomplete input is ignored, and dates that don't
exist show an error.

## Getting started

You need [Flutter](https://docs.flutter.dev/get-started/install) with Dart 3.2.4
or later.

```bash
git clone https://github.com/akfoorty7/NepaliDateConverter.git
cd NepaliDateConverter
make setup
make run
```

Without `make`, use `flutter pub get` and `flutter run`.

## Development

Run `make help` to list every command. Before opening a pull request, run:

```bash
make format
make check
```

- `lib/date_conversion.dart`: input checks and conversion
- `lib/main.dart`: the app's interface
- `test/`: conversion and interface tests

Bug reports and pull requests are welcome.

## License

[MIT](LICENSE)
