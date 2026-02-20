import 'package:equatable/equatable.dart';
import 'package:server_driven_ui/features/login/domain/entities/login_screen_entity.dart';

abstract class LoginState extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginLoaded extends LoginState {
  final LoginScreenEntity loginScreenEntity;
  LoginLoaded({required this.loginScreenEntity});
  @override
  List<Object?> get props => [loginScreenEntity];
}

class LoginError extends LoginState {
  final String message;

  LoginError(this.message);

  @override
  List<Object?> get props => [message];
}
