import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grabber/core/constants/app_strings.dart';

class SocialButtomWidget extends StatelessWidget {
  const SocialButtomWidget({
    super.key,
    required this.bkColor,
    this.fgColor,
    required this.title,
    required this.image,
    required this.titleColor,
    required this.onPressed,
  });

  final Color bkColor;
  final Color? fgColor;
  final Color titleColor;
  final String title;
  final String image;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: bkColor,
        foregroundColor: fgColor,
        elevation: 1,
        side: BorderSide(color: Colors.grey.shade300),
        minimumSize: Size(double.infinity, 50),
      ),
      icon: Image.asset(image, height: 24),
      label: Text(
        title,
        style: TextStyle(
          fontSize: 20.sp,
          fontWeight: FontWeight.w700,
          fontFamily: AppStrings.kfontFamily,
          color: titleColor,
        ),
      ),
      onPressed: onPressed,
    );
  }
}
