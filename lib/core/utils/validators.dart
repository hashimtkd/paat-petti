class Validators {
  static String? emailValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter email or phone number';
    } else {
      if (value.contains('@')) {
        final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
        if (!emailRegex.hasMatch(value)) {
          return 'Please enter a valid email address';
        }
      } else {
        final phoneRegex = RegExp(r'^\d{10}$');
        if (!phoneRegex.hasMatch(value)) {
          return 'Please enter a valid 10-digit phone number';
        }
      }
    }

    return null;
  }

  static String? passwordvalidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    } else {
      if (value.length < 6) {
        return 'Password must be at least 6 characters';
      }
      return null;
    }
  }
}
