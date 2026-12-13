class RegistrationModel {
  // Registration data
  String name;
  String email;
  String mobile;
  String password;
  String confirmPassword;

  RegistrationModel({
    this.name = '',
    this.email = '',
    this.mobile = '',
    this.password = '',
    this.confirmPassword = '',
  });

  // Name validation
  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your name';
    }

    name = value.trim();
    return null;
  }

  // Email validation
  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email';
    }

    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }

    email = value.trim();
    return null;
  }

  // Mobile validation
  String? validateMobile(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your mobile number';
    }

    if (!RegExp(r'^(?:\+977)?9[678][0-9]{8}$').hasMatch(value.trim())) {
      return 'Enter a valid Nepali mobile number';
    }
    
    mobile = value.trim();
    return null;
  }

  // Password validation
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }

    if (value.length < 8) {
      return 'Password must contain at least 8 characters';
    }

    password = value;
    return null;
  }

  // Confirm password validation
  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }

    if (value != password) {
      return 'Passwords do not match';
    }

    confirmPassword = value;
    return null;
  }

  // Check whether all registration data is valid
  bool get isValid {
    return name.isNotEmpty &&
        email.isNotEmpty &&
        mobile.isNotEmpty &&
        password.isNotEmpty &&
        confirmPassword == password;
  }
}
