import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/AppTheme.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW700.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

/// Icon + big value + label card, used across the dashboard and other
/// summary screens (fee totals, attendance totals, etc). [accentColor]
/// tints the icon badge so each stat reads as visually distinct.
class StatCard extends StatelessWidget {
  final String iconAsset;
  final String title;
  final String value;
  final String subtitle;
  final int accentColor;

  const StatCard({
    super.key,
    required this.iconAsset,
    required this.title,
    required this.value,
    required this.subtitle,
    this.accentColor = MyColors.themeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(MyColors.surfaceColor),
        borderRadius: BorderRadius.circular(AppTheme.radius),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Color(accentColor).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: SvgPicture.asset(
                  iconAsset,
                  height: 20,
                  width: 20,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: HeadingTextW600(
                  text: title,
                  centerAlign: false,
                  size: 15,
                  color: MyColors.black,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          HeadingTextW700(
            text: value,
            centerAlign: false,
            size: 32,
            color: MyColors.black,
          ),
          HeadingTextW500(
            text: subtitle,
            centerAlign: false,
            size: 12.5,
            color: MyColors.grayColor2,
          ),
        ],
      ),
    );
  }
}
