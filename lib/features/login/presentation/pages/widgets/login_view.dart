import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:server_driven_ui/core/constans.dart';
import 'package:server_driven_ui/features/login/presentation/pages/widgets/login_skeleton_loading.dart';

import '../../../../../global_widgets/global_button.dart';
import '../../../../../global_widgets/global_text.dart';
import '../../../../../global_widgets/global_text_field.dart';
import '../../../domain/entities/login_screen_entity.dart';
import '../../bloc/login_bloc.dart';
import '../../bloc/login_state.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  Widget buildComponent(
    BuildContext context,
    Component component,
    LoginLoaded state,
  ) {
    final size = MediaQuery.of(context).size;
    switch (component.type) {
      case "Image":
        return SizedBox(
          width: double.infinity,
          // height: MediaQuery.of(context).size.height * 0.33,
          child: CachedNetworkImage(
            imageUrl: Constans.baseUrl + component.value!,
            fit: BoxFit.cover,
          ),
        );
      case "Positioned":
        return Positioned(
          top: size.height * 0.30,
          left: 0,
          right: 0,
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(40)),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 25, sigmaY: 25),
              child: Container(
                height: size.height,
                width: size.width,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(40),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color(0xFF1B1028).withOpacity(0.75),
                      const Color(0xFF120C1C).withOpacity(0.85),
                      const Color(0xFF0C0813),
                    ],
                  ),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.15),
                    width: 1.2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFB379DF).withOpacity(0.25),
                      blurRadius: 40,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 32,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: buildComponentsInsideContainer(
                      context,
                      state.loginScreenEntity.components
                          .where(
                            (element) =>
                                element.type != 'Image' &&
                                element.type != "Positioned",
                          )
                          .toList(),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );

      default:
        return const SizedBox();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: BlocBuilder<LoginBloc, LoginState>(
          builder: (context, state) {
            if (state is LoginLoading) {
              return const LoginSkeletonLoading();
            }

            if (state is LoginLoaded) {
              return Stack(
                clipBehavior: Clip.none,
                children: state.loginScreenEntity.components
                    .map((c) => buildComponent(context, c, state))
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

  List<Widget> buildComponentsInsideContainer(
    BuildContext context,
    List<Component> components,
  ) {
    return components.map((component) {
      switch (component.type) {
        case "Text":
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: GlobalText(component: component),
          );

        case "TextField":
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: GlobalTextField(component: component),
          );

        case "Button":
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: GlobalButton(
              component: component,
              onPressed: () {
                print("Login Clicked");
              },
            ),
          );

        default:
          return const SizedBox();
      }
    }).toList();
  }
}
