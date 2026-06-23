class Validators {
  /// EMAIL VALIDATION
  static String? email(String value) {
    if (value.isEmpty) {
      return "Email is required";
    }

    final emailRegex = RegExp(
      r"^[a-zA-Z0-9._%+-]+@gmail.com$",
    );
    if (!emailRegex.hasMatch(value)) {
      return "Enter a valid email";
    }

    return null;
  }

  /// PASSWORD VALIDATION
  static String? password(String value) {
    if (value.isEmpty) {
      return "Password is required";
    }

    if (value.length < 8) {
      return "Password must be at least 8 characters";
    }

    // at least one uppercase letter
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return "Password must contain at least one uppercase letter";
    }

    // at least one lowercase letter
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return "Password must contain at least one lowercase letter";
    }

    // at least one number
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return "Password must contain at least one number";
    }

    // at least one special character
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>_\-+=/\\[\]~`]').hasMatch(value)) {
      return "Password must contain at least one special character";
    }

    return null;
  }

  /// REQUIRED FIELD (GENERIC)
  static String? required(String value, String fieldName) {
    if (value.trim().isEmpty) {
      return "$fieldName is required";
    }
    return null;
  }

  /// CONFIRM PASSWORD
  static String? confirmPassword(String password, String confirmPassword) {
    if (confirmPassword.isEmpty) {
      return "Confirm password is required";
    }

    if (password != confirmPassword) {
      return "Passwords do not match";
    }

    return null;
  }

  /// OTP VALIDATION
  static String? otp(String value) {
    if (value.isEmpty) {
      return "OTP is required";
    }

    if (value.length != 6) {
      return "OTP must be 6 digits";
    }

    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return "OTP must contain only numbers";
    }

    return null;
  }
}