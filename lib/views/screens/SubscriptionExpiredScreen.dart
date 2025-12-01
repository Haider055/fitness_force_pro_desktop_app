import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:flutter/material.dart';

class SubscriptionExpiredScreen extends StatefulWidget {
  const SubscriptionExpiredScreen({super.key});

  @override
  State<SubscriptionExpiredScreen> createState() =>
      _SubscriptionExpiredScreenState();
}

class _SubscriptionExpiredScreenState extends State<SubscriptionExpiredScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff8f9ff),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.lock_outline_rounded,
                  size: 60,
                  color: Colors.red,
                ),
              ),

              const SizedBox(height: 25),

              // Main title
              Text(
                "Subscription Expired",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Text(
                "Expired by ${Commons.expiryDate}",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 15,
                  color: Colors.red,
                ),
              ),

              const SizedBox(height: 12),

              // Subtitle
              const Text(
                "Your access has been temporarily disabled because your subscription has expired. Please renew to continue using the application.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  fontFamily: 'Poppins',
                  color: Colors.black54,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 30),
              HeadingTextW500(
                text: "Please Contact support to Renew subscription",
                centerAlign: true,
                size: 14,
                color: MyColors.black,
              ),
              HeadingTextW500(
                text: "Thank you for your trust.",
                centerAlign: true,
                size: 14,
                color: MyColors.black,
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}
