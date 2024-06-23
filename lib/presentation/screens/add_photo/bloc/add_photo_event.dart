part of '../add_photo_part.dart';

@freezed
class AddPhotoEvent with _$AddPhotoEvent {
  const factory AddPhotoEvent.postPhoto({
    required File file,
    String? name,
    String? description,
    List<String>? hashtags,
    DateTime? dateTime,
  }) = _PostPhoto;

  const factory AddPhotoEvent.pickImage() = _PickImage;
}
