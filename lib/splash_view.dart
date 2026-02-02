import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grabber/core/constants/app_colors.dart';
import 'package:grabber/core/constants/app_strings.dart';
import 'package:grabber/cubit/authcubit/auth_cubit.dart';
import 'package:grabber/cubit/authcubit/auth_state.dart';
import 'package:grabber/root_view.dart';
import 'package:grabber/features/auth/views/log_in_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<int> _textAnimation;

  final String text = 'Grabber';

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _textAnimation = StepTween(begin: 0, end: text.length).animate(_controller);

    _controller.forward();

    // check if user sign in
    Future.delayed(const Duration(milliseconds: 1300), () {
      final authCubit = context.read<AuthCubit>();
      authCubit.checkAuth(); 
      final state = authCubit.state;

      if (!mounted) return;

      if (state is AuthSuccess) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const RootView()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LogInView()),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(flex: 5),
            AnimatedBuilder(
              animation: _textAnimation,
              builder: (context, child) {
                return Text(
                  text.substring(0, _textAnimation.value),
                  style: TextStyle(
                    fontSize: 48.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: AppStrings.kfontFamily,
                    color: AppColors.kPrimaryColor,
                  ),
                );
              },
            ),
            const Spacer(flex: 5),
            Text(
              'By Ahmed Sayed',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: Colors.black54,
              ),
            ),
            const Spacer(flex: 1),
          ],
        ),
      ),
    );
  }
}
