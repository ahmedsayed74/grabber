import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grabber/core/constants/app_colors.dart';

class PhotoProfileWidget extends StatelessWidget {
  const PhotoProfileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          CircleAvatar(
            radius: 80.r,
            backgroundColor: AppColors.kPrimaryColor,
            child: Icon(Icons.person_2, size: 70.h),
          ),
          Positioned(
            bottom: 0,
            right: 10,
            child: CircleAvatar(
              backgroundColor: AppColors.kSecondaryColor,
              child: Icon(
                Icons.add_a_photo_outlined,
                color: AppColors.kPrimaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
