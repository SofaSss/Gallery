library data;

import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart' as cfs;
import 'package:data/resources/api_constants.dart';
import 'package:domain/domain.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as fvs;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/http.dart';
import 'package:retrofit/retrofit.dart';
import 'package:domain/usecases/usecases_part.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'data.g.dart';

part 'data.freezed.dart';

part 'dto/user_dto.dart';

part 'services/user_sign_up_api.dart';

part 'services/hashtag_service.dart';

part 'dto/user_sign_in_dto.dart';

part 'dto/token_dto.dart';

part 'dto/update_user_dto.dart';

part 'dto/update_password_dto.dart';

part 'repository/auth_repository.dart';

part 'repository/user_repository.dart';

part 'repository/hashtags_repository.dart';

part 'services/user_sign_in_api.dart';

part 'services/token_service.dart';

part 'services/user_service.dart';

part 'interceptors/access_token_interceptors.dart';

part 'exceptions/connection_exception.dart';

part 'exceptions/token_exception.dart';

part 'exceptions/api_error.dart';

part 'repository/token_repository.dart';

part 'helpers/has_network_helper.dart';

part 'dto/photo_dto.dart';

part 'dto/image_dto.dart';

part 'repository/photo_repository.dart';

part 'services/photos_api.dart';

part 'dto/wrapper_dto.dart';

part 'dto/post_photo_dto.dart';
