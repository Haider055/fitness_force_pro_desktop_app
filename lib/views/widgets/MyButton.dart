import 'package:fitness_force_desktop_app/Others/AppTheme.dart';
import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final int color;
  final int textColor;
  final bool isLoading;

  const MyButton({
    super.key,
    required this.text,
    required this.textColor,
    required this.color,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style:
          ElevatedButton.styleFrom(
            backgroundColor: Color(color),
            disabledBackgroundColor: Color(color).withValues(alpha: 0.6),
            elevation: 0,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
            ),
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 22),
          ).copyWith(
            overlayColor: WidgetStateProperty.resolveWith(
              (states) => states.contains(WidgetState.hovered)
                  ? Colors.white.withValues(alpha: 0.08)
                  : null,
            ),
          ),
      child: isLoading
          ? SizedBox(
              height: 18,
              width: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2.2,
                valueColor: AlwaysStoppedAnimation(Color(textColor)),
              ),
            )
          : Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
                color: Color(textColor),
              ),
            ),
    );
  }
}
