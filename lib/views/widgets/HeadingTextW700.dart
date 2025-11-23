import 'package:flutter/material.dart';

class HeadingTextW700 extends StatelessWidget {
  final String text;
  final bool centerAlign;
  final double size;
  final int color;
  const HeadingTextW700({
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
          fontWeight: FontWeight.w700,
          fontFamily: 'Poppins',
        ),
      ),
    );
  }
}
