import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grabber/core/constants/app_colors.dart';

class TotalQuantityWidget extends StatelessWidget {
  const TotalQuantityWidget({super.key, required this.totalPrice});
  final String totalPrice;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 80.h,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 186, 183, 183),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16).r,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Total : \$ $totalPrice ',
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),

            Container(
              width: 120.w,
              height: 45.h,
              decoration: BoxDecoration(
                color: AppColors.kPrimaryColor,
                borderRadius: BorderRadius.circular(10).r,
              ),
              child: Center(
                child: Text(
                  'Check out',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
