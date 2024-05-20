library data;

import 'package:data/resources/api_constants.dart';
import 'package:domain/domain.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as fvs;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/http.dart';
import 'package:retrofit/retrofit.dart';

part 'data.g.dart';

part 'data.freezed.dart';

part 'dto/user_sign_up_dto.dart';

part 'services/user_sign_up_api.dart';

part 'dto/user_sign_in_dto.dart';

part 'dto/token_dto.dart';

part 'repository/auth_repository.dart';

part 'services/user_sign_in_api.dart';

part 'services/token_service.dart';

part 'repository/token_repository.dart';
