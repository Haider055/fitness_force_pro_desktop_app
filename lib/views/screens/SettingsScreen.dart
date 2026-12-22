import 'package:fitness_force_desktop_app/Others/AppTheme.dart';
import 'package:fitness_force_desktop_app/Others/DBFunctions.dart';
import 'package:fitness_force_desktop_app/models/Settings.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool allowAdminToChangeFee = false;
  bool allowAdminToAssignTrainer = false;
  bool allowAdminToInputTrainerFee = false;
  bool keepGenderSensitive = false;
  bool checkExtraServicesWhenAddFee = false;
  Settings? settings;

  @override
  void initState() {
    super.initState();
    getSettings();
  }

  // ✅ Save all settings together every time
  void saveSettings() {
    Settings s = Settings(
      0,
      allowAdminToChangeFee: allowAdminToChangeFee ? "1" : "0",
      allowAdminToAssignTrainer: allowAdminToAssignTrainer ? "1" : "0",
      allowAdminToInputTrainerFee: allowAdminToInputTrainerFee ? "1" : "0",
      keepGenderSensitive: keepGenderSensitive ? "1" : "0",
      checkExtraServicesWhenAddFee: checkExtraServicesWhenAddFee ? "1" : "0",
    );
    Dbfunctions.saveSettings(s);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "General Settings",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(MyColors.black),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              "Control what admins can see and do across the app.",
              style: TextStyle(fontFamily: 'Poppins', color: Colors.grey[600]),
            ),
            const SizedBox(height: 20),
            _buildSettingCard("Keep Fixed Fee", allowAdminToChangeFee, (value) {
              setState(() => allowAdminToChangeFee = value);
              saveSettings();
            }),
            const SizedBox(height: 12),
            _buildSettingCard(
              "Allow to assign trainer",
              allowAdminToAssignTrainer,
              (value) {
                setState(() => allowAdminToAssignTrainer = value);
                saveSettings();
              },
            ),
            const SizedBox(height: 12),
            _buildSettingCard(
              "Allow to Input Trainer Fee",
              allowAdminToInputTrainerFee,
              (value) {
                setState(() => allowAdminToInputTrainerFee = value);
                saveSettings();
              },
            ),
            const SizedBox(height: 12),
            _buildSettingCard("Keep Gender Sensitive", keepGenderSensitive, (
              value,
            ) {
              setState(() => keepGenderSensitive = value);
              saveSettings();
            }),
            const SizedBox(height: 12),
            _buildSettingCard(
              "Check Extra Services When Add Fee",
              checkExtraServicesWhenAddFee,
              (value) {
                setState(() => checkExtraServicesWhenAddFee = value);
                saveSettings();
              },
            ),
          ],
        ),
      ),
    );
  }

  // Reusable card widget
  Widget _buildSettingCard(String title, bool value, Function(bool) onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.radius),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 15.5,
              fontWeight: FontWeight.w500,
            ),
          ),
          Switch(
            value: value,
            activeColor: const Color(MyColors.themeColor),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  void getSettings() async {
    settings = await Dbfunctions.getSettings();
    if (settings != null) {
      allowAdminToChangeFee = settings!.allowAdminToChangeFee == "1";
      allowAdminToAssignTrainer = settings!.allowAdminToAssignTrainer == "1";
      allowAdminToInputTrainerFee =
          settings!.allowAdminToInputTrainerFee == "1";
      keepGenderSensitive = settings!.keepGenderSensitive == "1"; // ✅
      checkExtraServicesWhenAddFee =
          settings!.checkExtraServicesWhenAddFee == "1";
    }
    setState(() {});
  }
}
