library data;

import 'package:data/resources/api_constants.dart';
import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/http.dart';
import 'package:retrofit/retrofit.dart';


part 'data.g.dart';
part 'data.freezed.dart';
part 'models/user_sign_up_dto.dart';
part 'repository/user_sign_up_repository.dart';
part 'services/user_sign_up_api.dart';
part 'models/user_sign_in_dto.dart';
part 'models/token_dto.dart';
part 'repository/auth_repository.dart';
part 'services/user_sign_in_api.dart';