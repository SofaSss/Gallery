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
    // final phoneRegExp =RegExp(r'\+\7\s\(\d{3}\)\s\d{3}\-\d{2}\-\d{2}');
    // bool isPhoneValid = phoneRegExp.hasMatch(phone);
    // if (!isPhoneValid) {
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
    final emailRegExp = RegExp(r'\@\w{4,6}\.\w{2,3}');
    bool isEmailValid = emailRegExp.hasMatch(email);
    if (!isEmailValid) {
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
    if (password.isEmpty) {
      return {
        InputErrorTypeEnum.password: InputFieldError.emptyField,
      };
    }else if (password != confirmPassword){
      return{
        InputErrorTypeEnum.password: InputFieldError.passwordNotMatch,
      };
    }
    return {};
  }
}
