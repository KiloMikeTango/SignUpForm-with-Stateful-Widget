mixin ValidationMixin {
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "Email can't be empty!";
    } else if (!value.contains("@gmail.com")) {
      return 'Please enter a valid email';
    }
    return null;
  }

  String? validatePassword(String? value) {
    //null if valid. Otherwise, string with error message.

    if (value == null || value.isEmpty) {
      return "Password can't be empty";
    } else if (value.length < 6) {
      return "Password length must be at least 6 characters";
    }
    return null;
  }
}
