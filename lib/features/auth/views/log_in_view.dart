import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:grabber/cubit/authcubit/auth_cubit.dart';
import 'package:grabber/cubit/authcubit/auth_state.dart';
import 'package:grabber/features/auth/views/sign_up_view.dart';
import 'package:grabber/features/auth/widgets/custom_button_widget.dart';
import 'package:grabber/features/auth/widgets/custom_divider_widget.dart';
import 'package:grabber/features/auth/widgets/custom_text_field_widget.dart';
import 'package:grabber/features/auth/widgets/custom_text_widget.dart';
import 'package:grabber/features/auth/widgets/forget_password_widget.dart';
import 'package:grabber/features/auth/widgets/have_an_account_widget.dart';
import 'package:grabber/features/auth/widgets/logo_app.dart';
import 'package:grabber/features/auth/widgets/social_buttom_widget.dart';
import 'package:grabber/features/home/view/home_view.dart';
import 'package:grabber/root_view.dart';

class LogInView extends StatefulWidget {
  const LogInView({super.key});

  @override
  State<LogInView> createState() => _LogInViewState();
}

class _LogInViewState extends State<LogInView> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _login() {
    if (_formKey.currentState!.validate()) {
      // Firebase
      // Cubit login
      debugPrint(emailController.text);
      debugPrint(passwordController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24).r,
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(90.h),
                Center(child: LogoApp()),
                Gap(60.h),

                const CustomTextWidget(text: 'Log In'),
                Gap(20.h),

                /// Email
                CustomTextFieldWidget(
                  controller: emailController,
                  textInputType: TextInputType.emailAddress,
                  hintText: 'Email',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email is required';
                    }
                    if (!value.contains('@')) {
                      return 'Enter a valid email';
                    }
                    return null;
                  },
                ),

                Gap(25.h),

                /// Password
                CustomTextFieldWidget(
                  controller: passwordController,
                  textInputType: TextInputType.visiblePassword,
                  hintText: 'Password',
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password is required';
                    }
                    if (value.length < 6) {
                      return 'Min 6 characters';
                    }
                    return null;
                  },
                ),

                Gap(20.h),

                // ====================
                // Reset Password
                // ===================
                BlocListener<AuthCubit, AuthState>(
                  listener: (context, state) {
                    if (state is ResetPasswordSuccess) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(state.message)));
                    } else if (state is AuthFailure) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(state.error)));
                    }
                  },
                  child: GestureDetector(
                    onTap: () {
                      context.read<AuthCubit>().resetPassword(
                        email: emailController.text.trim(),
                      );
                    },
                    child: const ForgetPasswordWidget(),
                  ),
                ),

                Gap(30.h),

                // ===============================
                // Login Button  with Email And Password
                // ===============================
                BlocProvider(
                  create: (_) => AuthCubit(),
                  child: BlocConsumer<AuthCubit, AuthState>(
                    listener: (context, state) {
                      if (state is AuthSuccess) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => HomeView()),
                        );
                      }
                      if (state is AuthFailure) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(state.error)));
                      }
                    },
                    builder: (context, state) {
                      if (state is AuthLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      return GestureDetector(
                        onTap: () {
                          context.read<AuthCubit>().loginWithEmail(
                            email: emailController.text,
                            password: passwordController.text,
                          );

                          _login();
                        },
                        child: CustomButtonWidget(text: 'Login'),
                      );
                    },
                  ),
                ),

                Gap(30.h),

                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const SignUpView()),
                    );
                  },
                  child: const HaveAnAccountWidget(
                    text: 'Don\'t have an account? ',
                    textTwo: 'Register Now',
                  ),
                ),

                Gap(10.h),
                const CustomDividerWidget(),
                Gap(20.h),

                // ==================
                //  Log in With Google
                // ==================
                BlocListener<AuthCubit, AuthState>(
                  listener: (context, state) {
                    if (state is AuthSuccess) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => RootView()),
                      );
                    } else if (state is AuthFailure) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(state.error)));
                    }
                  },
                  child: SocialButtomWidget(
                    onPressed: () {
                      context.read<AuthCubit>().signInWithGoogle();
                    },
                    bkColor: Colors.white,
                    fgColor: Colors.black,
                    titleColor: Colors.black,
                    title: 'Continue with Google',
                    image: 'images/auth/google.png',
                  ),
                ),

                Gap(20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
