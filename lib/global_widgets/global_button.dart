import 'package:flutter/material.dart';
import 'package:server_driven_ui/core/helper.dart';
import 'package:server_driven_ui/features/login/domain/entities/login_screen_entity.dart';

class GlobalButton extends StatefulWidget {
  final VoidCallback onPressed;
  final Component component;
  const GlobalButton({
    super.key,
    required this.onPressed,
    required this.component
  });

  @override
  State<GlobalButton> createState() =>
      _GlobalButtonState();
}

class _GlobalButtonState
    extends State<GlobalButton> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => isPressed = true),
      onTapUp: (_) {
        setState(() => isPressed = false);
        widget.onPressed();
      },
      onTapCancel: () => setState(() => isPressed = false),
      child: AnimatedScale(
        scale: isPressed ? 0.97 : 1,
        duration: const Duration(milliseconds: 120),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 55,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: const LinearGradient(
              colors: [
                Color(0xFF7F5AF0), 
                Color(0xFF6246EA), 
                Color(0xFF3A0CA3), 
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Color(0xFF7F5AF0).withOpacity(0.5),
                blurRadius: 15,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child:  Center(
            child: Text(
              widget.component.title??'',
              style: TextStyle(
                color: Helper.parseColor(widget.component.color),
                fontSize: widget.component.size?.toDouble(),
                fontFamily: widget.component.fontFamily,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}