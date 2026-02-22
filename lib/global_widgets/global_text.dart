import 'package:flutter/material.dart';
import 'package:server_driven_ui/features/login/domain/entities/login_screen_entity.dart';

import '../core/helper.dart';

class GlobalText extends StatelessWidget {
  const GlobalText({
    super.key,
    required this.component
  });
 final Component component;
  @override
  Widget build(BuildContext context) {
    return Text(
      component.value ?? "",
      style: TextStyle(
        fontSize: (component.size ?? 14.0).toDouble(),
        fontFamily: component.fontFamily ?? "IRANSans",
        color: Helper.parseColor(component.color),
      ),
      textAlign: Helper.textAlign(component.align ?? "center"),
    );
  }
}