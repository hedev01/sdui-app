import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:server_driven_ui/core/constans.dart';
import 'package:server_driven_ui/features/login/domain/entities/login_screen_entity.dart';

class GlobalTextField extends StatelessWidget {
  final bool obscure;
  final Component component;

  const GlobalTextField({
    super.key,
    this.obscure = false,
    required this.component,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: Colors.white.withOpacity(0.05),
            border: Border.all(
              color: Colors.white.withOpacity(0.15), 
              width: 1,
            ),
          ),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: TextField(
              obscureText: obscure,
              style: const TextStyle(color: Colors.white, fontSize: 14),
              decoration: InputDecoration(
                hintText: component.title,

                hintStyle: TextStyle(
                  color: Colors.white.withOpacity(0.5),
                  fontFamily: component.fontFamily,
                ),
                prefixIcon: component.prefixIcon != null
                    ? Image.network(
                        Constans.baseUrl + component.prefixIcon!,
                        color: Colors.white54,
                        scale: 4,
                      )
                    : null,
                // suffixIcon: component.suffixIcon != null
                //     ? Image.network(
                //         Constans.baseUrl + component.suffixIcon!,
                //         color: Colors.white54,
                //         scale: 4,
                //       )
                //     : null,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 18,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
