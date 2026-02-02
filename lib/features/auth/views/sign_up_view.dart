import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:grabber/cubit/authcubit/auth_cubit.dart';
import 'package:grabber/cubit/authcubit/auth_state.dart';
import 'package:grabber/features/auth/views/log_in_view.dart';
import 'package:grabber/features/auth/widgets/custom_button_widget.dart';
import 'package:grabber/features/auth/widgets/custom_text_field_widget.dart';
import 'package:grabber/features/auth/widgets/custom_text_widget.dart';
import 'package:grabber/features/auth/widgets/have_an_account_widget.dart';
import 'package:grabber/features/auth/widgets/logo_app.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final TextEditingController userController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    userController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _register() {
    if (_formKey.currentState!.validate()) {
      // Firebase register
      debugPrint(userController.text);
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

                const CustomTextWidget(text: 'Register'),
                Gap(20.h),

                /// Name
                CustomTextFieldWidget(
                  controller: userController,
                  textInputType: TextInputType.name,
                  hintText: 'Enter Your Name',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Name is required';
                    }
                    return null;
                  },
                ),

                Gap(25.h),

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

                Gap(50.h),

                // Register with Email And Password

                BlocProvider(
                  create: (_) => AuthCubit(),
                  child: BlocConsumer<AuthCubit, AuthState>(
                    listener: (context, state) {
                      if (state is AuthSuccess) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => LogInView()),
                        );
                      }
                      if (state is  AuthFailure) {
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
                          context.read<AuthCubit>().registerWithEmail(
                            name: userController.text,
                            email: emailController.text,
                            password: passwordController.text,
                          );

                          _register();
                        },
                        child: CustomButtonWidget(text: 'Register'),
                      );
                    },
                  ),
                ),

                Gap(30.h),

                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LogInView()),
                    );
                  },
                  child: const HaveAnAccountWidget(
                    text: 'Have an account? ',
                    textTwo: 'Log In',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
