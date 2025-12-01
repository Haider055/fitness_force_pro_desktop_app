import 'package:fitness_force_desktop_app/Others/DBFunctions.dart';
import 'package:fitness_force_desktop_app/models/Settings.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:get/get.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool allowAdminToChangeFee = false;
  late Settings? settings;
  @override
  void initState() {
    // it will call when frontend view is ready and shown
    getSettings();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: Padding(
        padding: const EdgeInsets.all(16.0), // optional padding around the card
        child: Card(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 12.0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Keep Fixed Fee",
                  style: TextStyle(fontFamily: 'Poppins', fontSize: 16),
                ),
                // Toggle button
                StatefulBuilder(
                  builder: (context, setState) {
                    bool isToggled = false;
                    return Switch(
                      value: allowAdminToChangeFee,
                      onChanged: (value) async {
                        setState(() {
                          allowAdminToChangeFee = value;
                          Settings settings = Settings(
                            0,
                            allowAdminToChangeFee: value ? "1" : "0",
                          );
                          Dbfunctions.saveSettings(settings);
                        });
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void getSettings() async {
    settings = await Dbfunctions.getSettings();
    if (settings != null) {
      allowAdminToChangeFee = settings!.allowAdminToChangeFee! == "1"
          ? true
          : false;
    }
    setState(() {});
  }
}
