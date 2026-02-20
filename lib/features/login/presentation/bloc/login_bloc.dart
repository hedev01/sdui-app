
import 'package:bloc/bloc.dart';
import 'package:server_driven_ui/features/login/domain/usecases/login_usecase.dart';
import 'package:server_driven_ui/features/login/presentation/bloc/login_event.dart';
import 'package:server_driven_ui/features/login/presentation/bloc/login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUsecase loginUsecase;
  LoginBloc({required this.loginUsecase}) : super(LoginInitial()) {
    on<LoadLoginScreen>(_onLoadLoginScreen);
  }

  Future<void> _onLoadLoginScreen(
    LoadLoginScreen event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoading());
    try {
      final screen = await loginUsecase();
      emit(LoginLoaded(loginScreenEntity: screen));
    } catch (e) {
      emit(LoginError('Failed to load screen'));
    }
  }
}
