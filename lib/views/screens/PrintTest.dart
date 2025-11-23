import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:flutter/widgets.dart';

class PrintTest extends StatefulWidget {
  const PrintTest({super.key});

  @override
  State<PrintTest> createState() => _PrintTestState();
}

class _PrintTestState extends State<PrintTest> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: GestureDetector(
          onTap: () {},
          child: HeadingTextW600(
            text: "Print",
            centerAlign: true,
            size: 30,
            color: MyColors.themeColor,
          ),
        ),
      ),
    );
  }
}
