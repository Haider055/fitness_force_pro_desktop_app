import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';

class Heading2 extends StatelessWidget {
  final String labelText;

  const Heading2({super.key, required this.labelText});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text(
        labelText,
        style: const TextStyle(
          color: Color(MyColors.themeBlueColor),
          fontWeight: FontWeight.w700,
          fontSize: 25.0,
        ),
      ),
    );
  }
}
