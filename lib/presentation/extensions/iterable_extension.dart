part of 'extensions_part.dart';

extension ImageIterableExtensions on List<PhotoModel> {
  Iterable<PhotoModel> whereImageNotNull() {
    return where((image) => image.image != null);
  }
}