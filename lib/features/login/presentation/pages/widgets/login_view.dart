import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/login_bloc.dart';
import '../../bloc/login_state.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  Widget buildComponent(BuildContext context, component) {
    switch (component.type) {
      case "Text":
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            component.value ?? "",
            style: const TextStyle(fontSize: 18),
          ),
        );

      case "Button":
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: ElevatedButton(
            onPressed: () {
              if (component.action == "showMessage") {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Button Clicked")),
                );
              }
            },
            child: Text(component.title ?? ""),
          ),
        );

      default:
        return const SizedBox();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocBuilder<LoginBloc, LoginState>(
          builder: (context, state) {
            if (state is LoginLoading) {
              return const CircularProgressIndicator();
            }

            if (state is LoginLoaded) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: state.loginScreenEntity.components
                    .map((c) => buildComponent(context, c))
                    .toList(),
              );
            }

            if (state is LoginError) {
              return Text(state.message);
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}