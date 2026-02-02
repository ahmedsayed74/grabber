import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grabber/core/constants/app_colors.dart';
import 'package:grabber/core/constants/app_strings.dart';

class CustomTextFieldWidget extends StatefulWidget {
  const CustomTextFieldWidget({
    super.key,
    required this.textInputType,
    required this.hintText,
    required this.controller,
    this.validator,
    this.textInputAction,
    this.isPassword = false,
  });

  final TextInputType textInputType;
  final String hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputAction? textInputAction;
  final bool isPassword;

  @override
  State<CustomTextFieldWidget> createState() => _CustomTextFieldWidgetState();
}

class _CustomTextFieldWidgetState extends State<CustomTextFieldWidget> {
  late bool _obscure;

  @override
  void initState() {
    super.initState();
    _obscure = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      keyboardType: widget.textInputType,
      obscureText: _obscure,
      textInputAction: widget.textInputAction,
      style: TextStyle(fontSize: 16.sp, fontFamily: AppStrings.kfontFamily),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.kSecondaryColor,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),

        hintText: widget.hintText,
        hintStyle: TextStyle(
          fontSize: 16.sp,
          color: Colors.grey.shade500,
          fontFamily: AppStrings.kfontFamily,
        ),

        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  _obscure ? Icons.visibility_off : Icons.visibility,
                  color: Colors.grey,
                ),
                onPressed: () {
                  setState(() {
                    _obscure = !_obscure;
                  });
                },
              )
            : null,

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10).r,
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10).r,
          borderSide: BorderSide.none,
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10).r,
          borderSide: const BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10).r,
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
    );
  }
}
