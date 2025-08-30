import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rickandmorty/Shared/Widget/Custom_button.dart';

import '../../Shared/styles/color.dart';
import '../localeCubit/locale_cubit.dart';
import '../styles/Text_styles.dart';

Widget buildLanguageScreen(BuildContext context) {
  LocaleCubit cubitLang = context.read<LocaleCubit>();
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;
  return Material(
    color: AppColor.textFieldBack.withOpacity(0.0),
    child: Container(
      width: width * 0.95,
      height: height * 0.45,
      margin: EdgeInsets.symmetric(
        horizontal: width * 0.03,
        vertical: height * 0.25,
      ),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: StatefulBuilder(
        builder: (context, setIt) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            mainAxisSize: MainAxisSize.min,
            children: [
              Theme(
                data: ThemeData(unselectedWidgetColor: AppColor.appColor),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: GestureDetector(
                    onTap: () {
                      cubitLang.lang = 'en';
                      setIt(() {});
                    },
                    child: Container(
                      height: height * 0.07,
                      decoration: BoxDecoration(
                        color: AppColor.textFieldBack,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Row(
                        children: [
                          Radio(
                            value: 'en',
                            groupValue: cubitLang.lang,
                            onChanged: (value) {
                              cubitLang.lang = value!;
                              setIt(() {});
                            },
                            activeColor: AppColor.appColor,
                          ),
                          Text(
                            'English',
                            style: customStyle(
                              AppColor.darkText,
                              16.sp,
                              FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Theme(
                data: ThemeData(unselectedWidgetColor: AppColor.appColor),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: GestureDetector(
                    onTap: () {
                      cubitLang.lang = 'ar';
                      setIt(() {});
                    },
                    child: Container(
                      height: height * 0.07,
                      decoration: BoxDecoration(
                        color: AppColor.textFieldBack,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Row(
                        children: [
                          Radio(
                            value: 'ar',
                            groupValue: cubitLang.lang,
                            onChanged: (value) {
                              cubitLang.lang = value!;
                              setIt(() {});
                              // cubitLang.changeLanguage(value);
                            },
                            activeColor: AppColor.appColor,
                          ),
                          Text(
                            'العربية',
                            style: customStyle(
                              AppColor.darkText,
                              16.sp,
                              FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30.h),
              Row(
                children: [
                  CustomButton(
                    onTap: () async {
                      await cubitLang.changeLanguage(context);

                      // Navigator.pop(context);
                    },
                    width: width * 0.4,
                    text: 'Save',
                  ),
                ],
              ),
            ],
          );
        },
      ),
    ),
  );
}
