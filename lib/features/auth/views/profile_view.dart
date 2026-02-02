import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:gap/gap.dart';
import 'package:grabber/core/constants/app_colors.dart';
import 'package:grabber/core/constants/app_strings.dart';
import 'package:grabber/cubit/authcubit/auth_cubit.dart';
import 'package:grabber/cubit/authcubit/auth_state.dart';
import 'package:grabber/features/auth/views/log_in_view.dart';
import 'package:grabber/features/auth/widgets/photo_profile_widget.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Profile',
              style: TextStyle(
                fontSize: 32.sp,
                color: AppColors.kPrimaryColor,
                fontWeight: FontWeight.w700,
                fontFamily: AppStrings.kfontFamily,
              ),
            ),


          //  =================
          // Sign Out
          // ==================
            BlocListener<AuthCubit, AuthState>(
              listener: (context, state) {
                if (state is AuthLoggedOut) {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LogInView()),
                    (route) => false,
                  );
                }
              },
              child: GestureDetector(
                onTap: () {
                  context.read<AuthCubit>().signOut();
                },
                child: Icon(Icons.logout, color: Colors.red, weight: 40.w),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Gap(50), PhotoProfileWidget(),

          Gap(20.h),

          //  info
          Text(
            'Ahmed Sayed',
            style: TextStyle(
              fontSize: 24.sp,
              color: AppColors.kPrimaryColor,
              fontFamily: AppStrings.kfontFamily,
              fontWeight: FontWeight.w700,
            ),
          ),

          //
        ],
      ),
    );
  }
}
