import 'package:server_driven_ui/features/login/domain/entities/login_screen_entity.dart';
import 'package:server_driven_ui/features/login/domain/repositories/login_repository.dart';

class LoginUsecase {
  final LoginRepository repository;
  LoginUsecase({required this.repository});

  Future<LoginScreenEntity> call() async {
    return await repository.getLoginScreen();
  }
}
