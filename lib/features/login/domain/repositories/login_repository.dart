import 'package:server_driven_ui/features/login/domain/entities/login_screen_entity.dart';

abstract class LoginRepository {
  Future<LoginScreenEntity> getLoginScreen();
}