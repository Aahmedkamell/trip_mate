abstract class Validators {
  static final _emailRegex = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[a-zA-Z]{2,}$');

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) return 'Email is required';
    if (!_emailRegex.hasMatch(value.trim())) return 'Enter a valid email';
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 6) return 'At least 6 characters';
    return null;
  }
  static String? confirmPassword(String? value, String password) {
  if (value == null || value.isEmpty) return 'Confirm your password';
  if (value != password) return 'Passwords do not match';
  return null;
}

  static String? name(String? value) {
    final name = value?.trim() ?? '';

    if (name.isEmpty) return 'Enter your name';
    if (name.length < 2) return 'Name is too short';
    if (!RegExp(r'^[\p{L} ]+$', unicode: true).hasMatch(name)) {
      return 'Name can only contain letters';
    }
    return null;
  }
}