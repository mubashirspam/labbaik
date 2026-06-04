class Validators {
  static String? required(String? value, [String field = 'Field']) {
    if (value == null || value.trim().isEmpty) return '$field is required.';
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.isEmpty) return 'Email is required.';
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
      return 'Enter a valid email.';
    }
    return null;
  }

  static String? minLength(String? value, int min) {
    if (value == null || value.length < min) {
      return 'Must be at least $min characters.';
    }
    return null;
  }

  static String? numeric(String? value) {
    if (value == null || value.isEmpty) return null;
    if (double.tryParse(value) == null) return 'Enter a valid number.';
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) return 'Password is required.';
    if (value.length < 8) return 'Password must be at least 8 characters.';
    return null;
  }

  static String? Function(String?) confirmPassword(String original) =>
      (value) {
        if (value == null || value.isEmpty) return 'Please confirm your password.';
        if (value != original) return 'Passwords do not match.';
        return null;
      };

    static String? phone(String? value) {
      if (value == null || value.trim().isEmpty) return null;
      if (!RegExp(r'^\d{7,15}$').hasMatch(value.trim())) {
        return 'Enter a valid phone number.';
      }
      return null;
    }
    
    static String? emailOrPhone(String? value) {
      if (value == null || value.trim().isEmpty) return null;
      if (email(value) == null || phone(value) == null) {
        return null;
      }
      return 'Enter a valid email or phone number.';
    }
    




  static String? Function(String?) combine(
    List<String? Function(String?)> validators,
  ) =>
      (value) {
        for (final v in validators) {
          final error = v(value);
          if (error != null) return error;
        }
        return null;
      };
}
