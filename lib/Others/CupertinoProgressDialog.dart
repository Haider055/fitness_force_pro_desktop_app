import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class CupertinoProgressDialog extends StatelessWidget {
  const CupertinoProgressDialog({Key? key, required this.msg})
    : super(key: key);
  final String msg;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      height: 70,
      child: Center(
        child: Lottie.asset(
          "lib/assets/icons/ffp_logo_loading.json",
          height: 50,
          width: 50,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
