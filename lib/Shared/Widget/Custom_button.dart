import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../styles/Text_styles.dart';
import '../styles/color.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.color,
    this.onTap,
    this.width,
    this.height,
    required this.text,
    this.textColor,
    this.borderColor,
  });
  final Color? color;
  final Color? textColor;
  final Color? borderColor;
  final double? width;
  final double? height;
  final String text;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (onTap != null) {
          onTap!();
        }
      },
      child: Container(
        width: width ?? 200.w,
        height: height ?? 50.h,
        padding: EdgeInsets.all(5.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color ?? AppColor.appColor,
          border: Border.all(color: borderColor ?? AppColor.appColor),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Text(
          text,
          style: customStyle(textColor ?? Colors.white, 13.sp, FontWeight.bold),
        ),
      ),
    );
  }
}
