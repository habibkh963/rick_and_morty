import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../styles/Text_styles.dart';
import '../styles/color.dart';

class CustomTextField extends StatelessWidget {
  TextEditingController? controller;
  String hintText;
  TextInputType keyboardType;
  bool obscureText;
  bool withoutBorder;
  bool? readOnly;
  bool? isStyledGreyAndborderd;
  Widget? prefix;
  Widget? suffix;
  String? lable;
  String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function()? onTap;
  final void Function(String)? onFieldSubmitted;
  CustomTextField({
    super.key,
    this.isStyledGreyAndborderd,
    this.lable,
    this.onTap,
    this.readOnly,
    this.withoutBorder = false,
    this.validator,
    this.onFieldSubmitted,
    this.onChanged,
    this.prefix,
    this.suffix,
    this.controller,
    required this.hintText,
    required this.keyboardType,
    required this.obscureText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        lable == null
            ? SizedBox()
            : Text(
              lable ?? '',
              style: customStyle(AppColor.black, 15.sp, FontWeight.w600),
            ),
        lable == null ? SizedBox() : SizedBox(height: 5.h),
        TextFormField(
          onChanged: onChanged,
          onTapOutside: (event) {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          readOnly: readOnly ?? false,
          inputFormatters:
              keyboardType == TextInputType.phone
                  ? [NumberPlusFormatter()]
                  : null,
          validator: validator,
          onTap: onTap,
          onFieldSubmitted: onFieldSubmitted,
          maxLines: keyboardType == TextInputType.multiline ? 200 : 1,
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          style: customStyle(AppColor.black, 15.sp, FontWeight.normal),
          cursorColor: AppColor.scondaryColor,

          decoration: InputDecoration(
            hintStyle: customStyle(
              isStyledGreyAndborderd == true
                  ? AppColor.darkText
                  : AppColor.appColor,
              15.sp,
              FontWeight.normal,
            ),
            prefixIcon: prefix,
            suffixIcon: suffix,
            errorStyle: const TextStyle(fontFamily: 'Cairo'),
            contentPadding: EdgeInsets.symmetric(
              vertical: 3.w,
              horizontal: 10.w,
            ),

            constraints: BoxConstraints(
              maxHeight: keyboardType == TextInputType.multiline ? 150.h : 60.w,
              maxWidth: 340.w,
            ),

            filled: true,

            //   focusColor: AppColors.orange,
            fillColor: AppTheme.textFieldBack,
            //  iconColor: AppColors.orange,
            //  labelStyle: TextStyle(color: AppColors.orange),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                isStyledGreyAndborderd == true ? 10.r : 12.r,
              ),
              borderSide: BorderSide(
                color:
                    isStyledGreyAndborderd == true
                        ? !withoutBorder
                            ? AppColor.appColor.withOpacity(0.5)
                            : AppColor.textFieldBack
                        : AppColor.textFieldBack,
              ),
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide(
                color:
                    isStyledGreyAndborderd == true
                        ? !withoutBorder
                            ? AppColor.appColor.withOpacity(0.5)
                            : AppColor.textFieldBack
                        : AppColor.textFieldBack,
              ),
              borderRadius: BorderRadius.circular(
                isStyledGreyAndborderd == true ? 10.r : 12.r,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                isStyledGreyAndborderd == true ? 10.r : 12.r,
              ),
              borderSide: const BorderSide(color: AppColor.scondaryColor),
            ),

            hintText: hintText,
          ),
        ),
      ],
    );
  }
}

class NumberPlusFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String text = newValue.text;

    // Allow only digits and +
    String filtered = text.replaceAll(RegExp(r'[^0-9+]'), '');

    // Ensure + only appears once and only at the beginning
    if (filtered.contains('+')) {
      filtered = filtered.replaceAll('+', ''); // remove all +
      filtered = '+' + filtered; // add one + at beginning
    }

    return TextEditingValue(
      text: filtered,
      selection: TextSelection.collapsed(offset: filtered.length),
    );
  }
}
