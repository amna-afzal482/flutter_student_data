class Validators {
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter your name";
    }
    if (value.trim().length < 3) {
      return "Minimum 3 characters";
    }
    return null;
  }

  static String? validateUsername(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter username";
    }

    if (value.length < 4) {
      return "Username must be at least 4 characters";
    }
    if (value.contains(" ")) {
      return "Spaces are not allowed";
    }

    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter email";
    }

    if (!value.contains("@")) {
      return "Invalid email";
    }

    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter password";
    }

    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }
    if (!value.contains("@")) {
      return "Invalid password";
    }

    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Phone number is required";
    }

    value = value.trim();

    final phoneRegex = RegExp(r'^03\d{9}$');

    if (!phoneRegex.hasMatch(value)) {
      return "Enter a valid Pakistani phone number";
    }

    return null;
  }

  static String? validateDepartment(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Department is required";
    }

    return null;
  }

  static String? validateSemester(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Semester is required";
    }

    return null;
  }

  static String? validateStudentId(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Student ID is required";
    }

    value = value.trim();

    // Example: STU12345, CS23045, 2023-SE-001
    if (value.length < 5) {
      return "Student ID must be at least 5 characters";
    }

    if (value.contains(' ')) {
      return "Student ID cannot contain spaces";
    }

    return null;
  }
}
