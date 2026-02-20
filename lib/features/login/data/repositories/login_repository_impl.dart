import 'package:server_driven_ui/features/login/data/datasource/login_remote_datasource.dart';
import 'package:server_driven_ui/features/login/domain/entities/login_screen_entity.dart';
import 'package:server_driven_ui/features/login/domain/repositories/login_repository.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginRemoteDatasource remoteDataSource;

  LoginRepositoryImpl({required this.remoteDataSource});
  @override
  Future<LoginScreenEntity> getLoginScreen() async {
    return await remoteDataSource.getLoginScreen();
  }
}
