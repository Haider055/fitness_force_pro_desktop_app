import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';

class Headingdescription extends StatelessWidget {
  final String text;
  final double size;
  final bool centerAlign;
  final int color;
  const Headingdescription({
    required this.text,
    required this.color,
    required this.centerAlign,
    required this.size,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text(
        text,
        textAlign: centerAlign ? TextAlign.center : TextAlign.start,
        style: TextStyle(
          color: Color(color),
          fontSize: size,
          fontWeight: FontWeight.w400,
          fontFamily: 'Poppins',
        ),
      ),
    );
  }
}
