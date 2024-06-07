part of '../data.dart';

@RestApi()
abstract class PhotosApi {
  factory PhotosApi(
    Dio dio, {
    String? baseUrl,
  }) = _PhotosApi;

  @GET('api/photos')
  Future<ResponseWrapperDto<PhotoDto>> getPhoto({ //асинхронный запрос, результатом которого будет объект ResponseWrapperDto, содержащий данные типа PhotoDto.
    @Query('new')  bool? newPhotos,
    @Query('popular')  bool? popularPhotos,
    @Query('page')  int? page,
    @Query('limit')  int? limit,
    @Query('name') String? name,
  });

  @GET('api/photos/{id}')
  Future<PhotoDto> getPhotoById({
    @Path('id') required String id, //@Path указывает, что id - часть пути запроса
  });


}
