import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/AppTheme.dart';

class TextFormFieldWhiteText extends StatelessWidget {
  final String labelText;
  final bool readOnly;
  final TextEditingController fieldController;

  const TextFormFieldWhiteText({
    super.key,
    required this.labelText,
    required this.readOnly,
    required this.fieldController,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: fieldController,
      readOnly: readOnly,
      style: const TextStyle(
        fontWeight: FontWeight.w600,
        color: Color(MyColors.white),
      ),
      cursorColor: const Color(MyColors.themeBlueColor),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.08),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        labelText: labelText,
        labelStyle: const TextStyle(color: Color(MyColors.hintBlueColor)),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Color(MyColors.themeBlueColor),
            width: 1.2,
          ),
          borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Color(MyColors.themeBlueColor),
            width: 1.8,
          ),
          borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "please Enter Name";
        }
        return null;
      },
    );
  }
}
