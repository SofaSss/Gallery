part of 'extensions_part.dart';

extension CustomCircularProgressIndicator on CircularProgressIndicator {
  static Widget custom() {
    return const CircularProgressIndicator(
      strokeWidth: 1.5,
      color: AppColors.gray,
    );
  }
}