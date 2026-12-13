
class LoginModel {
  String email;
  String password;

  LoginModel({
    this.email = '',
    this.password = '',
  });

  // Email validation
  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email';
    }

    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$')
        .hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }

    email = value.trim();
    return null;
  }

  // Password validation
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }

    password = value;
    return null;
  }

  // Check whether login fields are valid
  bool get isValid {
    return email.isNotEmpty && password.isNotEmpty;
  }
}
