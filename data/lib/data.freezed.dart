// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserSignUpDto _$UserSignUpDtoFromJson(Map<String, dynamic> json) {
  return _UserSignUpDto.fromJson(json);
}

/// @nodoc
mixin _$UserSignUpDto {
  String get email => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  String get fullName => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;
  String get username => throw _privateConstructorUsedError;
  DateTime? get birthday => throw _privateConstructorUsedError;
  List<String> get roles => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserSignUpDtoCopyWith<UserSignUpDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserSignUpDtoCopyWith<$Res> {
  factory $UserSignUpDtoCopyWith(
          UserSignUpDto value, $Res Function(UserSignUpDto) then) =
      _$UserSignUpDtoCopyWithImpl<$Res, UserSignUpDto>;
  @useResult
  $Res call(
      {String email,
      String phone,
      String fullName,
      String password,
      String username,
      DateTime? birthday,
      List<String> roles});
}

/// @nodoc
class _$UserSignUpDtoCopyWithImpl<$Res, $Val extends UserSignUpDto>
    implements $UserSignUpDtoCopyWith<$Res> {
  _$UserSignUpDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? phone = null,
    Object? fullName = null,
    Object? password = null,
    Object? username = null,
    Object? birthday = freezed,
    Object? roles = null,
  }) {
    return _then(_value.copyWith(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: null == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      birthday: freezed == birthday
          ? _value.birthday
          : birthday // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      roles: null == roles
          ? _value.roles
          : roles // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserSignUpDtoImplCopyWith<$Res>
    implements $UserSignUpDtoCopyWith<$Res> {
  factory _$$UserSignUpDtoImplCopyWith(
          _$UserSignUpDtoImpl value, $Res Function(_$UserSignUpDtoImpl) then) =
      __$$UserSignUpDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String email,
      String phone,
      String fullName,
      String password,
      String username,
      DateTime? birthday,
      List<String> roles});
}

/// @nodoc
class __$$UserSignUpDtoImplCopyWithImpl<$Res>
    extends _$UserSignUpDtoCopyWithImpl<$Res, _$UserSignUpDtoImpl>
    implements _$$UserSignUpDtoImplCopyWith<$Res> {
  __$$UserSignUpDtoImplCopyWithImpl(
      _$UserSignUpDtoImpl _value, $Res Function(_$UserSignUpDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? phone = null,
    Object? fullName = null,
    Object? password = null,
    Object? username = null,
    Object? birthday = freezed,
    Object? roles = null,
  }) {
    return _then(_$UserSignUpDtoImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: null == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      birthday: freezed == birthday
          ? _value.birthday
          : birthday // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      roles: null == roles
          ? _value._roles
          : roles // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserSignUpDtoImpl extends _UserSignUpDto {
  const _$UserSignUpDtoImpl(
      {required this.email,
      required this.phone,
      required this.fullName,
      required this.password,
      required this.username,
      required this.birthday,
      required final List<String> roles})
      : _roles = roles,
        super._();

  factory _$UserSignUpDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserSignUpDtoImplFromJson(json);

  @override
  final String email;
  @override
  final String phone;
  @override
  final String fullName;
  @override
  final String password;
  @override
  final String username;
  @override
  final DateTime? birthday;
  final List<String> _roles;
  @override
  List<String> get roles {
    if (_roles is EqualUnmodifiableListView) return _roles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_roles);
  }

  @override
  String toString() {
    return 'UserSignUpDto(email: $email, phone: $phone, fullName: $fullName, password: $password, username: $username, birthday: $birthday, roles: $roles)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserSignUpDtoImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.birthday, birthday) ||
                other.birthday == birthday) &&
            const DeepCollectionEquality().equals(other._roles, _roles));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, email, phone, fullName, password,
      username, birthday, const DeepCollectionEquality().hash(_roles));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserSignUpDtoImplCopyWith<_$UserSignUpDtoImpl> get copyWith =>
      __$$UserSignUpDtoImplCopyWithImpl<_$UserSignUpDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserSignUpDtoImplToJson(
      this,
    );
  }
}

abstract class _UserSignUpDto extends UserSignUpDto {
  const factory _UserSignUpDto(
      {required final String email,
      required final String phone,
      required final String fullName,
      required final String password,
      required final String username,
      required final DateTime? birthday,
      required final List<String> roles}) = _$UserSignUpDtoImpl;
  const _UserSignUpDto._() : super._();

  factory _UserSignUpDto.fromJson(Map<String, dynamic> json) =
      _$UserSignUpDtoImpl.fromJson;

  @override
  String get email;
  @override
  String get phone;
  @override
  String get fullName;
  @override
  String get password;
  @override
  String get username;
  @override
  DateTime? get birthday;
  @override
  List<String> get roles;
  @override
  @JsonKey(ignore: true)
  _$$UserSignUpDtoImplCopyWith<_$UserSignUpDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserSignInDto _$UserSignInDtoFromJson(Map<String, dynamic> json) {
  return _UserSignInDto.fromJson(json);
}

/// @nodoc
mixin _$UserSignInDto {
  String get userName => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserSignInDtoCopyWith<UserSignInDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserSignInDtoCopyWith<$Res> {
  factory $UserSignInDtoCopyWith(
          UserSignInDto value, $Res Function(UserSignInDto) then) =
      _$UserSignInDtoCopyWithImpl<$Res, UserSignInDto>;
  @useResult
  $Res call({String userName, String password});
}

/// @nodoc
class _$UserSignInDtoCopyWithImpl<$Res, $Val extends UserSignInDto>
    implements $UserSignInDtoCopyWith<$Res> {
  _$UserSignInDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userName = null,
    Object? password = null,
  }) {
    return _then(_value.copyWith(
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserSignInDtoImplCopyWith<$Res>
    implements $UserSignInDtoCopyWith<$Res> {
  factory _$$UserSignInDtoImplCopyWith(
          _$UserSignInDtoImpl value, $Res Function(_$UserSignInDtoImpl) then) =
      __$$UserSignInDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String userName, String password});
}

/// @nodoc
class __$$UserSignInDtoImplCopyWithImpl<$Res>
    extends _$UserSignInDtoCopyWithImpl<$Res, _$UserSignInDtoImpl>
    implements _$$UserSignInDtoImplCopyWith<$Res> {
  __$$UserSignInDtoImplCopyWithImpl(
      _$UserSignInDtoImpl _value, $Res Function(_$UserSignInDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userName = null,
    Object? password = null,
  }) {
    return _then(_$UserSignInDtoImpl(
      userName: null == userName
          ? _value.userName
          : userName // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserSignInDtoImpl extends _UserSignInDto {
  const _$UserSignInDtoImpl({required this.userName, required this.password})
      : super._();

  factory _$UserSignInDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserSignInDtoImplFromJson(json);

  @override
  final String userName;
  @override
  final String password;

  @override
  String toString() {
    return 'UserSignInDto(userName: $userName, password: $password)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserSignInDtoImpl &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.password, password) ||
                other.password == password));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, userName, password);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserSignInDtoImplCopyWith<_$UserSignInDtoImpl> get copyWith =>
      __$$UserSignInDtoImplCopyWithImpl<_$UserSignInDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserSignInDtoImplToJson(
      this,
    );
  }
}

abstract class _UserSignInDto extends UserSignInDto {
  const factory _UserSignInDto(
      {required final String userName,
      required final String password}) = _$UserSignInDtoImpl;
  const _UserSignInDto._() : super._();

  factory _UserSignInDto.fromJson(Map<String, dynamic> json) =
      _$UserSignInDtoImpl.fromJson;

  @override
  String get userName;
  @override
  String get password;
  @override
  @JsonKey(ignore: true)
  _$$UserSignInDtoImplCopyWith<_$UserSignInDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TokenDto _$TokenDtoFromJson(Map<String, dynamic> json) {
  return _TokenDto.fromJson(json);
}

/// @nodoc
mixin _$TokenDto {
  @JsonKey(name: 'refresh_token')
  String get refreshToken => throw _privateConstructorUsedError;
  @JsonKey(name: 'access_token')
  String get accessToken => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TokenDtoCopyWith<TokenDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TokenDtoCopyWith<$Res> {
  factory $TokenDtoCopyWith(TokenDto value, $Res Function(TokenDto) then) =
      _$TokenDtoCopyWithImpl<$Res, TokenDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'refresh_token') String refreshToken,
      @JsonKey(name: 'access_token') String accessToken});
}

/// @nodoc
class _$TokenDtoCopyWithImpl<$Res, $Val extends TokenDto>
    implements $TokenDtoCopyWith<$Res> {
  _$TokenDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? refreshToken = null,
    Object? accessToken = null,
  }) {
    return _then(_value.copyWith(
      refreshToken: null == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String,
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TokenDtoImplCopyWith<$Res>
    implements $TokenDtoCopyWith<$Res> {
  factory _$$TokenDtoImplCopyWith(
          _$TokenDtoImpl value, $Res Function(_$TokenDtoImpl) then) =
      __$$TokenDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'refresh_token') String refreshToken,
      @JsonKey(name: 'access_token') String accessToken});
}

/// @nodoc
class __$$TokenDtoImplCopyWithImpl<$Res>
    extends _$TokenDtoCopyWithImpl<$Res, _$TokenDtoImpl>
    implements _$$TokenDtoImplCopyWith<$Res> {
  __$$TokenDtoImplCopyWithImpl(
      _$TokenDtoImpl _value, $Res Function(_$TokenDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? refreshToken = null,
    Object? accessToken = null,
  }) {
    return _then(_$TokenDtoImpl(
      refreshToken: null == refreshToken
          ? _value.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String,
      accessToken: null == accessToken
          ? _value.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TokenDtoImpl extends _TokenDto {
  const _$TokenDtoImpl(
      {@JsonKey(name: 'refresh_token') required this.refreshToken,
      @JsonKey(name: 'access_token') required this.accessToken})
      : super._();

  factory _$TokenDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$TokenDtoImplFromJson(json);

  @override
  @JsonKey(name: 'refresh_token')
  final String refreshToken;
  @override
  @JsonKey(name: 'access_token')
  final String accessToken;

  @override
  String toString() {
    return 'TokenDto(refreshToken: $refreshToken, accessToken: $accessToken)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TokenDtoImpl &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken) &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, refreshToken, accessToken);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TokenDtoImplCopyWith<_$TokenDtoImpl> get copyWith =>
      __$$TokenDtoImplCopyWithImpl<_$TokenDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TokenDtoImplToJson(
      this,
    );
  }
}

abstract class _TokenDto extends TokenDto {
  const factory _TokenDto(
          {@JsonKey(name: 'refresh_token') required final String refreshToken,
          @JsonKey(name: 'access_token') required final String accessToken}) =
      _$TokenDtoImpl;
  const _TokenDto._() : super._();

  factory _TokenDto.fromJson(Map<String, dynamic> json) =
      _$TokenDtoImpl.fromJson;

  @override
  @JsonKey(name: 'refresh_token')
  String get refreshToken;
  @override
  @JsonKey(name: 'access_token')
  String get accessToken;
  @override
  @JsonKey(ignore: true)
  _$$TokenDtoImplCopyWith<_$TokenDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
