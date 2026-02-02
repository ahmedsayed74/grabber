import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grabber/core/constants/app_colors.dart';
import 'package:grabber/core/constants/app_strings.dart';

class LogoApp extends StatelessWidget {
  const LogoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 95.h,
      backgroundColor: AppColors.kSecondaryColor,
      child: Center(
        child: Text(
          'Grabber',
          style: TextStyle(
            fontSize: 32.sp,
            fontWeight: FontWeight.w800,
            color: AppColors.kPrimaryColor,
            fontFamily: AppStrings.kfontFamily,
          ),
        ),
      ),
    );
  }
}
