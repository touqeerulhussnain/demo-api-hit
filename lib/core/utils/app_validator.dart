class AppValidator {
  static String? validateRequired(
    String? value, {
    String fieldName = 'Field',
    int? maxLength,
  }) {
    if (value == null || value.trim().isEmpty) {
      if (maxLength != null && value!.length > maxLength) {}
      return '$fieldName is required';
    }
    return null; // valid
  }
}
