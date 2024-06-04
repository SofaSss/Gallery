import 'dart:async';
import 'package:domain/usecases/usecases_part.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'initial_event.dart';

part 'initial_state.dart';

part 'initial_bloc.freezed.dart';

class InitialBloc extends Bloc<InitialEvent, InitialState> {
  InitialBloc(this.tokenUseCase) : super(const InitialState()) {
    on<InitialEvent>(_initialEvent);
  }

  final TokenUseCases tokenUseCase;

  Future<void> _initialEvent(InitialEvent event, Emitter<InitialState> emit) async {
    final String? token = await tokenUseCase.getAccessToken();
    final bool isFirstRun = await tokenUseCase.isFirstRun();
    await tokenUseCase.setIsFirstRun(isFirstRun: isFirstRun);
    if (token != null) {
      emit(
        state.copyWith(
          status: InitialStateStatus.toMainScreen,
        ),
      );
    } else {
      emit(
        state.copyWith(
          status: InitialStateStatus.toAuthorizationScreen,
        ),
      );
    }
  }
}
