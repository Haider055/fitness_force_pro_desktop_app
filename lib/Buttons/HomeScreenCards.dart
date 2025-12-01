import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';

class HomeScreenCards extends StatelessWidget {
  String cardName;
  VoidCallback onpress;
  HomeScreenCards({super.key, required this.cardName, required this.onpress});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width / 3,
      child: Card(
        elevation: 12.0,
        color: const Color(MyColors.themeBlueColor),
        child: InkWell(
          splashColor: Colors.black54,
          onTap: onpress,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: SizedBox(
                child: Text(
                  cardName,
                  style: const TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
