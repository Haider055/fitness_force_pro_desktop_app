import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';

class MyButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final int color;
  final int textColor;

  const MyButton({
    super.key,
    required this.text,
    required this.textColor,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(color), // White background
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(9), // Border radius 9
        ),
        side: BorderSide(color: Colors.grey.shade300), // Optional border
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 16, color: Color(textColor)),
      ),
    );
  }
}
