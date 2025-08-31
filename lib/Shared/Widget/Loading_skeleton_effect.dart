import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../styles/Text_styles.dart';
import 'loading_theme.dart';

enum LoadingEffectType {
  attributes,
  byid,
  home,
  editAd,
  privacy,
  cars, // second type
}

class LoadingSkeletonEffect extends StatelessWidget {
  final LoadingEffectType type;

  const LoadingSkeletonEffect.home({Key? key})
    : type = LoadingEffectType.home,
      super(key: key);

  @override
  Widget build(BuildContext context) {
    // switch (type) {

    // case LoadingEffectType.home:
    return _buildCarHomeLayout(context);

    // }
  }

  Widget _buildCarHomeLayout(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(12.0.h),
      child: Column(
        // mainAxisAlignment: MainAxisAlignment.sta,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Skeleton.rectangular(
                width: media(context).width * 0.5,
                height: media(context).width * 0.05,
              ),

              Skeleton.rectangular(
                width: media(context).width * 0.15,
                height: media(context).width * 0.03,
              ),
            ],
          ),
          SizedBox(height: 15.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Skeleton.rectangular(
                width: media(context).width * 0.95,
                height: media(context).width * 0.55,
              ),
            ],
          ),
          SizedBox(height: 15.h),

          SizedBox(height: 15.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Skeleton.rectangular(
                width: media(context).width * 0.95,
                height: media(context).width * 0.55,
              ),
            ],
          ),
          SizedBox(height: 10.h),
        ],
      ),
    );
  }
}
