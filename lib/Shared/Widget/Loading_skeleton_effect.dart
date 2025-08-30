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

  const LoadingSkeletonEffect.attributes({Key? key})
    : type = LoadingEffectType.attributes,
      super(key: key);
  const LoadingSkeletonEffect.privacy({Key? key})
    : type = LoadingEffectType.privacy,
      super(key: key);
  const LoadingSkeletonEffect.byID({Key? key})
    : type = LoadingEffectType.byid,
      super(key: key);
  const LoadingSkeletonEffect.editAd({Key? key})
    : type = LoadingEffectType.editAd,
      super(key: key);
  const LoadingSkeletonEffect.home({Key? key})
    : type = LoadingEffectType.home,
      super(key: key);
  const LoadingSkeletonEffect.cars({Key? key})
    : type = LoadingEffectType.cars,
      super(key: key);

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case LoadingEffectType.attributes:
        return _buildAttributesLayout(context);
      case LoadingEffectType.cars:
        return _buildCarsListLayout(context);
      case LoadingEffectType.byid:
        return _buildCarByIDLayout(context);
      case LoadingEffectType.editAd:
        return _buildEditLayout(context);
      case LoadingEffectType.home:
        return _buildCarHomeLayout(context);
      case LoadingEffectType.privacy:
        return _buildPrivacyLayout(context);
    }
  }

  Widget _buildAttributesLayout(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 10.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Skeleton.rectangular(width: 100.w, height: 20.w),
          Skeleton.rectangular(width: 130.w, height: 35.w),
        ],
      ),
    );
  }

  Widget _buildCarsListLayout(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Skeleton.rectangular(width: media(context).width, height: 200.h),
        SizedBox(height: 10.h),
        Skeleton.rectangular(width: media(context).width, height: 60.w),
        SizedBox(height: 5.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Skeleton.circular(width: 15.w, height: 15.w),
            Skeleton.rectangular(width: 80.w, height: 20.w),

            Skeleton.rectangular(width: 80.w, height: 20.w),
            Skeleton.circular(width: 15.w, height: 15.w),
          ],
        ),
        SizedBox(height: 10.h),
      ],
    );
  }

  Widget _buildCarByIDLayout(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(12.0.h),
      child: Column(
        // mainAxisAlignment: MainAxisAlignment.sta,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10.h),
          Skeleton.rectangular(width: media(context).width, height: 200.h),
          SizedBox(height: 10.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Skeleton.rectangular(
                width: media(context).width * 0.5,
                height: media(context).width * 0.12,
              ),
              Skeleton.rectangular(
                width: media(context).width * 0.15,
                height: media(context).width * 0.12,
              ),
              Skeleton.rectangular(
                width: media(context).width * 0.15,
                height: media(context).width * 0.12,
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Skeleton.rectangular(width: media(context).width, height: 100.w),
          SizedBox(height: 10.h),
          LoadingSkeletonEffect.attributes(),
          SizedBox(height: 10.h),
          LoadingSkeletonEffect.attributes(),
          SizedBox(height: 10.h),
          LoadingSkeletonEffect.attributes(),
          SizedBox(height: 10.h),
          Skeleton.rectangular(
            width: media(context).width * 0.5,
            height: media(context).width * 0.05,
          ),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Skeleton.rectangular(
                width: media(context).width * 0.4,
                height: media(context).width * 0.4,
              ),
              SizedBox(width: 10.h),
              Skeleton.rectangular(
                width: media(context).width * 0.4,

                height: media(context).width * 0.4,
              ),
            ],
          ),
          SizedBox(height: 10.h),
        ],
      ),
    );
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
                width: media(context).width * 0.45,
                height: media(context).width * 0.55,
              ),
              SizedBox(width: 10.h),
              Skeleton.rectangular(
                width: media(context).width * 0.45,
                height: media(context).width * 0.55,
              ),
            ],
          ),
          SizedBox(height: 15.h),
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
                width: media(context).width * 0.45,
                height: media(context).width * 0.55,
              ),
              SizedBox(width: 10.h),
              Skeleton.rectangular(
                width: media(context).width * 0.45,
                height: media(context).width * 0.55,
              ),
            ],
          ),
          SizedBox(height: 10.h),
        ],
      ),
    );
  }

  Widget _buildEditLayout(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(12.0.h),
      child: Column(
        // mainAxisAlignment: MainAxisAlignment.sta,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 50.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Skeleton.circular(
                width: media(context).width * 0.3,
                height: media(context).width * 0.3,
              ),
              // Skeleton.rectangular(
              //   width: media(context).width * 0.5,
              //   height: media(context).width * 0.12,
              // ),
              Column(
                children: [
                  Skeleton.rectangular(
                    width: media(context).width * 0.5,
                    height: media(context).width * 0.062,
                  ),
                  SizedBox(height: 15.h),
                  Skeleton.rectangular(
                    width: media(context).width * 0.5,
                    height: media(context).width * 0.052,
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 25.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Skeleton.rectangular(
                width: media(context).width * 0.5,
                height: 25.h,
              ),
              Skeleton.rectangular(
                width: media(context).width * 0.2,
                height: 25.h,
              ),
            ],
          ),
          SizedBox(height: 15.h),
          Skeleton.rectangular(width: media(context).width, height: 50.w),
          SizedBox(height: 10.h),
          LoadingSkeletonEffect.attributes(),
          SizedBox(height: 10.h),
          LoadingSkeletonEffect.attributes(),
          SizedBox(height: 10.h),
          LoadingSkeletonEffect.attributes(),
          SizedBox(height: 10.h),
          Skeleton.rectangular(
            width: media(context).width * 0.5,
            height: media(context).width * 0.05,
          ),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Skeleton.rectangular(
                width: media(context).width * 0.4,
                height: media(context).width * 0.4,
              ),
              SizedBox(width: 10.h),
              Skeleton.rectangular(
                width: media(context).width * 0.4,

                height: media(context).width * 0.4,
              ),
            ],
          ),
          SizedBox(height: 10.h),
        ],
      ),
    );
  }

  Widget _buildPrivacyLayout(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(12.0.h),
      child: Column(
        // mainAxisAlignment: MainAxisAlignment.sta,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 50.h),

          Skeleton.rectangular(
            width: media(context).width * 0.5,
            height: media(context).width * 0.062,
          ),
          SizedBox(height: 15.h),
          Skeleton.rectangular(
            width: media(context).width * 0.5,
            height: media(context).width * 0.052,
          ),
          SizedBox(height: 25.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Skeleton.rectangular(
                width: media(context).width * 0.5,
                height: 25.h,
              ),
            ],
          ),
          SizedBox(height: 15.h),
          Skeleton.rectangular(width: media(context).width * 0.6, height: 60.w),
          SizedBox(height: 10.h),
          Skeleton.rectangular(width: media(context).width, height: 15.w),
          SizedBox(height: 10.h),
          Skeleton.rectangular(width: media(context).width * 0.6, height: 15.w),
          SizedBox(height: 10.h),
          Skeleton.rectangular(width: media(context).width * 0.8, height: 15.w),
          SizedBox(height: 10.h),

          Skeleton.rectangular(width: media(context).width * 0.7, height: 15.w),
          SizedBox(height: 10.h),
          Skeleton.rectangular(
            width: media(context).width * 0.55,
            height: 15.w,
          ),
          SizedBox(height: 10.h),
          Skeleton.rectangular(width: media(context).width * 0.3, height: 15.w),
          SizedBox(height: 10.h),
          Skeleton.rectangular(width: media(context).width * 0.7, height: 15.w),
          SizedBox(height: 10.h),
          Skeleton.rectangular(width: media(context).width * 0.6, height: 15.w),
          SizedBox(height: 10.h),
          Skeleton.rectangular(width: media(context).width, height: 15.w),
          SizedBox(height: 10.h),
          Skeleton.rectangular(width: media(context).width * 0.6, height: 15.w),
          SizedBox(height: 10.h),
          Skeleton.rectangular(width: media(context).width, height: 15.w),
          SizedBox(height: 10.h),
          Skeleton.rectangular(width: media(context).width * 0.6, height: 15.w),
          SizedBox(height: 10.h),
          Skeleton.rectangular(width: media(context).width, height: 15.w),
          SizedBox(height: 10.h),
          Skeleton.rectangular(width: media(context).width * 0.6, height: 15.w),
          SizedBox(height: 10.h),
          Skeleton.rectangular(width: media(context).width, height: 15.w),
          SizedBox(height: 10.h),
          Skeleton.rectangular(width: media(context).width * 0.6, height: 15.w),
          SizedBox(height: 10.h),
          Skeleton.rectangular(width: media(context).width, height: 15.w),
        ],
      ),
    );
  }
}
