import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class NotificatnIconWithBadget extends StatelessWidget {
  final int itemCount;
  final VoidCallback onPressed;

  const NotificatnIconWithBadget({
    super.key,
    required this.itemCount,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return GestureDetector(
        onTap: onPressed,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: const Color(MyColors.grayColor2).withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(5.0),
                child: SvgPicture.asset(
                  "lib/assets/icons/noificationIcon.svg",
                  height: 22,
                  width: 22,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            if (Commons.showNotificationIcon.value)
              Positioned(
                right: 1,
                top: 1,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: Color(MyColors.themeColor),
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(minWidth: 6, minHeight: 6),
                  child: Card(
                    color: const Color(MyColors.themeColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(22),
                    ),
                    child: const SizedBox(),
                  ),
                ),
              ),
          ],
        ),
      );
    });
  }
}
