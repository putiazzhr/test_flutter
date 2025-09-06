class EmailValidator {
  static bool isValid(String? email) {
    if (email == null || email.isEmpty) return false;
    
    // Regex sederhana untuk validasi email
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return regex.hasMatch(email);
  }
}