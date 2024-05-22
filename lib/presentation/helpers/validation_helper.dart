part of 'helpers.dart';

class ValidationHelper {
  static Map<InputErrorTypeEnum, InputFieldError> validateText({
    required String text,
  }) {
    if (text.isEmpty) {
      return {
        InputErrorTypeEnum.userName: InputFieldError.emptyField,
      };
    }
    return {};
  }

  static Map<InputErrorTypeEnum, InputFieldError> validatePhone({
    required String phone,
  }) {
    // final phoneRegExp = RegExp(r'\+\7\s\(\d{3}\)\s\d{3}\-\d{2}\-\d{2}');
    // bool isPhoneValid = phoneRegExp.hasMatch(phone);
    // if (!isPhoneValid && phone.isNotEmpty) {
    //   return {InputErrorTypeEnum.phone: InputFieldError.wrongPhoneNumber};
    // } else
      if (phone.isEmpty) {
      return {InputErrorTypeEnum.phone: InputFieldError.emptyField};
    }
    return {};
  }

  static Map<InputErrorTypeEnum, InputFieldError> validateEmail({
    required String email,
  }) {
    final emailRegExp = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
    bool isEmailValid = emailRegExp.hasMatch(email);
    if (!isEmailValid && email.isNotEmpty) {
      return {InputErrorTypeEnum.email: InputFieldError.incorrectMail};
    } else if (email.isEmpty) {
      return {InputErrorTypeEnum.email: InputFieldError.emptyField};
    }
    return {};
  }

  static Map<InputErrorTypeEnum, InputFieldError> validatePassword({
    required String password,
    required String confirmPassword,
  }) {
    final passwordRegExp = RegExp(r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$');
    bool isPasswordValid = passwordRegExp.hasMatch(password);

    if (password.isEmpty) {
      return {
        InputErrorTypeEnum.password: InputFieldError.emptyField,
      };
    } else if (!isPasswordValid && password.isNotEmpty) {
      return {
        InputErrorTypeEnum.password: InputFieldError.insecurePassword,
      };
    } else if (password != confirmPassword) {
      return {
        InputErrorTypeEnum.password: InputFieldError.passwordNotMatch,
      };
    }
    return {};
  }

  static Map<InputErrorTypeEnum, InputFieldError> validateSignInPassword({
    required String password,
  }) {
    if (password.isEmpty) {
      return {
        InputErrorTypeEnum.password: InputFieldError.emptyField,
      };
    }
    return {};
  }
}
