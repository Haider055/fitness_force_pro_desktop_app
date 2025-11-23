import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';

class Heading1 extends StatelessWidget {
  final String labelText;

  const Heading1({super.key, required this.labelText});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text(
        labelText,
        style: const TextStyle(
          fontFamily: 'Poppins',
          color: Color(MyColors.black),
          fontWeight: FontWeight.w700,
          fontSize: 32.0,
        ),
      ),
    );
  }
}
