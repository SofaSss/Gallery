part of 'extensions_part.dart';

extension InputFieldErrorX on InputFieldError {
  String localize(S locale) {
    return switch (this) {
      //this это экзмепляр класса
      InputFieldError.nameExists => locale.nameExists,
      InputFieldError.wrongPhoneNumber => locale.wrongPhoneNumber,
      InputFieldError.incorrectMail => locale.incorrectMail,
      InputFieldError.incorrectPassword => locale.incorrectPassword,
      InputFieldError.passwordNotMatch => locale.passwordsNotMath,
      InputFieldError.emptyField => locale.emptyField,
      InputFieldError.insecurePassword => locale.insecurePassword,
    };
  }
}
