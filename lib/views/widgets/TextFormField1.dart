import 'dart:ui';

import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';

class Textformfield1 extends StatelessWidget {
  final String labelText;
  final bool readOnly;
  final TextEditingController fieldController;

  const Textformfield1({
    super.key,
    required this.labelText,
    required this.readOnly,
    required this.fieldController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: HeadingTextW500(
            text: labelText,
            centerAlign: false,
            size: 15,
            color: MyColors.black,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 2.5),
          child: SizedBox(
            height: 36,
            child: TextFormField(
              controller: fieldController,
              readOnly: readOnly,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 15,
                color: Color(MyColors.lightBlack),
              ),
              cursorColor: const Color(MyColors.grayUnFocus),
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                floatingLabelBehavior: FloatingLabelBehavior.never,
                labelStyle: const TextStyle(
                  color: Color.fromARGB(255, 202, 201, 201),
                  fontSize: 14,
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                    color: Color(MyColors.grayUnFocus),
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                    color: Color(MyColors.themeColor),
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "please Enter Name";
                }
                return null;
              },
            ),
          ),
        ),
      ],
    );
  }
}
