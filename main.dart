import 'dart:math';

class LockAndKey {
  final Random _random = Random();

  // Check password strength
  // Strong: 12+ chars, mix of upper, lower, numbers, special symbols
  // Medium: 8+ chars, letters + numbers
  // Weak: everything else
  String validatePassword(String password) {
    final hasUpper = password.contains(RegExp(r'[A-Z]'));
    final hasLower = password.contains(RegExp(r'[a-z]'));
    final hasNum = password.contains(RegExp(r'[0-9]'));
    final hasSpecial = password.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'));

    if (password.length >= 12 && hasUpper && hasLower && hasNum && hasSpecial) {
      return "Strong";
    } else if (password.length >= 8 && hasLower && hasNum) {
      return "Intermediate";
    } else {
      return "Weak";
    }
  }

  // Make a password based on level
  // strong → 16 chars (everything mixed)
  // intermediate → 10 chars (letters + numbers)
  // low → 6 chars (only lowercase)
  String generatePassword(String level) {
    String chars;
    int length;

    if (level == 'strong') {
      chars =
          'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#\$%^&*(),.?":{}|<>';
      length = 16;
    } else if (level == 'intermediate') {
      chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
      length = 10;
    } else if (level == 'low') {
      chars = 'abcdefghijklmnopqrstuvwxyz';
      length = 6;
    } else {
      throw ArgumentError("Invalid level");
    }

    return List.generate(length, (_) => chars[_random.nextInt(chars.length)])
        .join();
  }
}

void main() {
  final lock = LockAndKey();

  // Making some passwords
  print("Strong: ${lock.generatePassword('strong')}");
  print("Intermediate: ${lock.generatePassword('intermediate')}");
  print("Low: ${lock.generatePassword('low')}");

  // Checking some passwords
  print("'Hello123!@#' → ${lock.validatePassword('Hello123!@#')}");
  print("'abc12345' → ${lock.validatePassword('abc12345')}");
  print("'abc' → ${lock.validatePassword('abc')}");
}
