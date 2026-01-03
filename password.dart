import 'dart:math';

class PasswordUtil {
  static final _random = Random.secure();

  // Character sets
  static const String _lower = 'abcdefghijklmnopqrstuvwxyz';
  static const String _upper = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  static const String _numbers = '0123456789';
  static const String _symbols = '!@#\$%^&*()-_=+[]{};:,.<>?';

  /* ------------------ VALIDATION METHODS ------------------ */

  static bool isLowStrength(String password) {
    return password.length >= 6 &&
        RegExp(r'^[a-zA-Z]+$').hasMatch(password);
  }

  static bool isIntermediateStrength(String password) {
    return password.length >= 8 &&
        RegExp(r'^(?=.*[a-zA-Z])(?=.*\d)[a-zA-Z\d]+$')
            .hasMatch(password);
  }

  static bool isStrongPassword(String password) {
    return password.length >= 12 &&
        RegExp(
                r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).+$')
            .hasMatch(password);
  }

  /* ------------------ GENERATION METHODS ------------------ */

  static String generateLowPassword({int length = 6}) {
    return _generatePassword(_lower + _upper, length);
  }

  static String generateIntermediatePassword({int length = 8}) {
    return _generatePassword(_lower + _upper + _numbers, length);
  }

  static String generateStrongPassword({int length = 12}) {
    return _generatePassword(
        _lower + _upper + _numbers + _symbols, length);
  }

  /* ------------------ CORE GENERATOR ------------------ */

  static String _generatePassword(String chars, int length) {
    return List.generate(
      length,
      (index) => chars[_random.nextInt(chars.length)],
    ).join();
  }
}
