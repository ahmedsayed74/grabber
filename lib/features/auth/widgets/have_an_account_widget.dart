import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grabber/core/constants/app_colors.dart';
import 'package:grabber/core/constants/app_strings.dart';

class HaveAnAccountWidget extends StatelessWidget {
  const HaveAnAccountWidget({super.key, required this.text, required this.textTwo});

  final String text;
  final String textTwo;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text.rich(
        TextSpan(
          text: text,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade500,
            fontFamily: AppStrings.kfontFamily,
          ),
          children: [
            TextSpan(
              text: textTwo,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.kPrimaryColor,
                fontFamily: AppStrings.kfontFamily,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
