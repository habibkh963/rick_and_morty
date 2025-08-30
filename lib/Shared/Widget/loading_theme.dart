import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:shimmer/shimmer.dart';

import '../styles/color.dart';

class Skeleton extends StatelessWidget {
  final double width;
  final double height;
  ShapeBorder? shapeBorder;
  Skeleton.rectangular({super.key, required this.width, required this.height}) {
    shapeBorder = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10.r),
    );
  }
  Skeleton.circular({
    super.key,
    required this.width,
    required this.height,
    this.shapeBorder = const CircleBorder(),
  });
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColor.scondaryColor.withOpacity(0.3),
      highlightColor: Theme.of(context).canvasColor,
      child: Container(
        width: width,
        height: height,
        decoration: ShapeDecoration(
          shape: shapeBorder!,
          color: AppColor.scondaryColor.withOpacity(0.2),
        ),
      ),
    );
  }
}
