class AppConstants {
  static const String error = "Ошибка";
  static const String empty = '';
  static const String whitespace = ' ';
  static const String mask = '+7 (###) ###-##-##';
  static final phoneRegExp = RegExp(r'^\+\d\s\(\d{3}\)\s\d{3}-\d{2}-\d{2}$');
  static final telRegExp = RegExp(r'[0-9]');
  static final emailRegExp = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
  static final passwordRegExp = RegExp(r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$');
  static const int limit = 12;
}
