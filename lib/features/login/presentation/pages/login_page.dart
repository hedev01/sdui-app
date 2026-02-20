import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:server_driven_ui/features/login/domain/usecases/login_usecase.dart';
import 'package:server_driven_ui/features/login/presentation/pages/widgets/login_view.dart';

import '../../data/datasource/login_remote_datasource.dart';
import '../../data/repositories/login_repository_impl.dart';
import '../bloc/login_bloc.dart';
import '../bloc/login_event.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = LoginRepositoryImpl(
      remoteDataSource: LoginRemoteDatasource(),
    );
    final usecase = LoginUsecase(repository: repository);

    return BlocProvider(
      create: (_) => LoginBloc(loginUsecase: usecase)..add(LoadLoginScreen()),
      child: const LoginView(),
    );
  }
}
