import 'package:intl/intl.dart';

class AppFormatters {
  AppFormatters._();

  static const String _defaultLocale = 'ru_RU';

  static String currency(
    double amount, {
    String currencyCode = 'USD',
    String locale = _defaultLocale,
  }) {
    final symbol = switch (currencyCode.toUpperCase()) {
      'USD' => '\$',
      'RUB' => '₽',
      'EUR' => '€',
      _ => currencyCode,
    };

    return NumberFormat.currency(
      locale: locale,
      symbol: symbol,
      decimalDigits: 2,
    ).format(amount);
  }

  static String streams(
    int count, {
    bool compact = false,
    String locale = _defaultLocale,
  }) {
    if (compact && count >= 10000) {
      return NumberFormat.compact(locale: locale).format(count);
    }
    return NumberFormat.decimalPattern(locale).format(count);
  }

  static String releaseDate(
      DateTime date, {
        String locale = _defaultLocale,
      }) {
    return DateFormat('d MMM y', locale).format(date.toLocal());
  }

  static String updateDate(
    DateTime date, {
    String locale = _defaultLocale,
  }) {
    return DateFormat('d MMM, HH:mm', locale).format(date.toLocal());
  }
}
