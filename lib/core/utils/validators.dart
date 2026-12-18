class Validators {
  Validators._();

  static final RegExp _emailRegExp = RegExp(
    r'^[a-zA-Z0-9.!#$%&’*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)+$',
  );

  static String? email(
    String? value, {
    required String emptyMessage,
    required String invalidMessage,
  }) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return emptyMessage;
    }
    if (!_emailRegExp.hasMatch(trimmed)) {
      return invalidMessage;
    }
    return null;
  }

  static String? password(
    String? value, {
    required String emptyMessage,
    required String minLengthMessage,
    int minLength = 6,
  }) {
    if (value == null || value.isEmpty) {
      return emptyMessage;
    }
    if (value.length < minLength) {
      return minLengthMessage;
    }
    return null;
  }
}
