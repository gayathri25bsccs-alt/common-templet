/// Reusable validators and safe input parsing for quiz and form fields.
///
/// Validators follow the `FormFieldValidator<String>` convention: they return
/// `null` when the value is valid, or a user-facing error message otherwise.
abstract final class ValidationHelpers {
  static final RegExp _emailPattern = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  static final RegExp _controlChars = RegExp(r'[\x00-\x08\x0B\x0C\x0E-\x1F]');
  static final RegExp _multiSpace = RegExp(r'\s+');

  /// Maximum length accepted for free-text form fields.
  static const int maxTextLength = 500;

  /// Trims [value] and collapses repeated whitespace into single spaces.
  static String sanitize(String? value) {
    if (value == null) {
      return '';
    }
    return value.replaceAll(_controlChars, '').trim().replaceAll(_multiSpace, ' ');
  }

  /// Returns `true` when [value] contains only safe, printable text within
  /// [maxLength] characters.
  static bool isSafeInput(String? value, {int maxLength = maxTextLength}) {
    if (value == null) {
      return true;
    }
    return value.length <= maxLength && !_controlChars.hasMatch(value);
  }

  /// Requires a non-empty value after sanitizing.
  static String? validateRequired(String? value, {String field = 'This field'}) {
    if (sanitize(value).isEmpty) {
      return '$field is required.';
    }
    return null;
  }

  /// Requires a value of at least [minLength] characters after sanitizing.
  static String? validateMinLength(
    String? value,
    int minLength, {
    String field = 'This field',
  }) {
    final text = sanitize(value);
    if (text.isEmpty) {
      return '$field is required.';
    }
    if (text.length < minLength) {
      return '$field must be at least $minLength characters.';
    }
    return null;
  }

  /// Requires a value no longer than [maxLength] characters and free of
  /// control characters.
  static String? validateSafeText(
    String? value, {
    int maxLength = maxTextLength,
    String field = 'This field',
  }) {
    final raw = value ?? '';
    if (raw.length > maxLength) {
      return '$field must be $maxLength characters or fewer.';
    }
    if (!isSafeInput(raw, maxLength: maxLength)) {
      return '$field contains invalid characters.';
    }
    return null;
  }

  /// Validates an optional or required email address.
  static String? validateEmail(String? value, {bool required = true}) {
    final text = sanitize(value);
    if (text.isEmpty) {
      return required ? 'Email is required.' : null;
    }
    if (!_emailPattern.hasMatch(text)) {
      return 'Enter a valid email address.';
    }
    return null;
  }

  /// Validates that a quiz answer has been selected.
  static String? validateQuizAnswer(int? selectedIndex) {
    if (selectedIndex == null) {
      return 'Please select an answer.';
    }
    if (selectedIndex < 0) {
      return 'Selected answer is invalid.';
    }
    return null;
  }

  /// Validates that [selectedIndex] points at an existing option.
  static String? validateQuizAnswerFor(
    int? selectedIndex, {
    required int optionCount,
  }) {
    final base = validateQuizAnswer(selectedIndex);
    if (base != null) {
      return base;
    }
    if (selectedIndex! >= optionCount) {
      return 'Selected answer is invalid.';
    }
    return null;
  }

  /// Safely parses an integer, returning [fallback] for null or malformed
  /// input instead of throwing.
  static int safeParseInt(Object? value, {int fallback = 0}) {
    if (value is int) {
      return value;
    }
    if (value is num && value.isFinite) {
      return value.toInt();
    }
    if (value is String) {
      return int.tryParse(value.trim()) ?? fallback;
    }
    return fallback;
  }

  /// Safely parses a double, returning [fallback] for null or malformed input.
  static double safeParseDouble(Object? value, {double fallback = 0}) {
    if (value is num && value.isFinite) {
      return value.toDouble();
    }
    if (value is String) {
      final parsed = double.tryParse(value.trim());
      if (parsed != null && parsed.isFinite) {
        return parsed;
      }
    }
    return fallback;
  }

  /// Clamps [value] between [min] and [max]; useful before saving scores.
  static int clampInt(int value, {int min = 0, required int max}) {
    if (max < min) {
      return min;
    }
    return value.clamp(min, max);
  }
}
