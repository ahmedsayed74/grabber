import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grabber/core/constants/app_colors.dart';
import 'package:grabber/core/constants/app_strings.dart';


class CustomButtonWidget extends StatelessWidget {
  const CustomButtonWidget({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 55.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15).r,
        color: AppColors.kPrimaryColor,
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            fontFamily: AppStrings.kfontFamily,
          ),
        ),
      ),
    );
  }
}
