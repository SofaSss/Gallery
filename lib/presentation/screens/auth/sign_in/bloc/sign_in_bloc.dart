part of '../signin_part.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
  SignInBloc(this.userUseCase, this.storage) : super(const SignInState()) {
    on<_SignIn>(_signInEvent);
    on<_SaveTokens>(_saveTokensEvent);
  }

  final UserUseCase userUseCase;
  final FlutterSecureStorage storage;

  Future<void> _signInEvent(
    _SignIn event,
    Emitter<SignInState> emit,
  ) async {
    emit(
      state.copyWith(
       // status: SignInStatus.loading,
        status: SignInStatus.loaded,
      ),
    );

    final tokens = await userUseCase.signIn(
      email: event.email,
      password: event.password,
    );


    emit(
      state.copyWith(
        status: SignInStatus.loaded,
      ),
    );
  }

  Future<void> _saveTokensEvent(_SaveTokens event, Emitter<SignInState> emit) async {
    await storage.write(key: 'accessToken', value: event.accessToken);
    await storage.write(key: 'refreshToken', value: event.refreshToken);
    emit(
      state.copyWith(
        accessToken: event.accessToken,
        refreshToken: event.refreshToken,
      ),
    );
  }
}
