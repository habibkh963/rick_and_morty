import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Shared/themeCubit/theme_cubit.dart';
import '../Widget/CharactersCard.dart';

import '../../../../Shared/Widget/Loading_skeleton_effect.dart';
import '../../../../Shared/Widget/custom_text_field.dart';
import '../../../../Shared/styles/Text_styles.dart';
import '../../../../Shared/styles/color.dart';

import '../../../../assets/assets.dart';

import '../cubit/bottom_nav_bar_cubit.dart';
import '../cubit/home_page_cubit.dart';
import '../../../../Shared/Widget/theme_toggle.dart';

class HomePageScreen extends StatelessWidget {
  HomePageScreen({
    super.key,
    required this.scaffoldKey,
    required this.bottomNavBarCubit,
  });
  final BottomNavBarCubit bottomNavBarCubit;
  final GlobalKey<ScaffoldState> scaffoldKey;
  bool? connectedToNetwork;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, _) {
        return Scaffold(
          key: scaffoldKey,

          body: Column(
            children: [
              Container(
                width: media(context).width,
                height: media(context).height * 0.2,
                // constraints: constraints,
                decoration: BoxDecoration(
                  color: AppColor.appColor,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(10.r),
                  ),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return Stack(
                      children: [
                        Positioned(
                          left: 0,

                          top: 0,
                          child: Transform(
                            alignment: Alignment.center,
                            transform: Matrix4.identity()..rotateY(3.1416),
                            child: Image.asset(
                              Assets.of(context).icon.rick_png,
                              height: 150.h,
                            ),
                          ),
                        ),
                        Positioned(
                          left: null,
                          top: constraints.maxHeight * 0.25,
                          right: 10.w,
                          child: Transform(
                            alignment: Alignment.center,
                            transform: Matrix4.identity()..rotateY(0),
                            child: Image.asset(
                              Assets.of(context).images.rickandmortytext_png,
                              width: media(context).width * 0.4,
                            ),
                          ),
                        ),
                        Positioned(
                          left: 10.w,

                          right: null,
                          top: constraints.maxHeight * 0.6,
                          width: media(context).width,
                          height: 100.h,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                child: SizedBox(
                                  width: media(context).width * 0.6,
                                  child: CustomTextField(
                                    hintText: '',
                                    onFieldSubmitted: (p0) {},
                                    prefix: Icon(
                                      Icons.search,
                                      color: AppColor.appColor,
                                    ),
                                    keyboardType: TextInputType.text,
                                    obscureText: false,
                                    isStyledGreyAndborderd: true,
                                  ),
                                ),
                              ),
                              SizedBox(width: 60.w),
                            ],
                          ),
                        ),
                        Positioned(
                          right: 5.w,

                          top: constraints.maxHeight * 0.6,
                          child: ThemeToggle(
                            size: 40.w,
                            iconColor: Colors.white,
                            backgroundColor: Colors.transparent,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              //body
              Expanded(
                child: BlocProvider(
                  create: (context) => HomePageCubit(context),
                  child: BlocBuilder<HomePageCubit, HomePageState>(
                    builder: (context, state) {
                      HomePageCubit homePageCubit =
                          context.read<HomePageCubit>();

                      // Load characters on first build
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        if (homePageCubit.home == null) {
                          homePageCubit.getCharacters();
                        }
                      });
                      //GraphQl Code Implementation Commented I Made It Both Ways
                      //  return Query(
                      //               options: QueryOptions(
                      //                 document: gql(homePageCubit.charactersQuery),
                      //                 variables: {"page": homePageCubit.currentPage},
                      //               ),
                      //               builder: (result, {fetchMore, refetch}) {
                      //                 if (result.hasException) {
                      //                   checkConnectivityStatus().then((value) {
                      //                     connectedToNetwork = value;
                      //                   });
                      //                   log(result.exception.toString());
                      //                 }
                      //                 if (!result.isLoading && !result.hasException) {
                      //                   final parsed = Map<String, dynamic>.from(result.data!);
                      //                   homePageCubit.parseData(parsed);
                      //                 }
                      //                 homePageCubit.setRefetchFunction = refetch;
                      //                 homePageCubit.setFetchMoreFunction = fetchMore;
                      //                 return ((result.isLoading || state is HomePageLoading) &&
                      //                         (!homePageCubit.loadingMore))
                      return BlocBuilder<HomePageCubit, HomePageState>(
                        builder: (context, state) {
                          return (state is HomePageLoading &&
                                  !homePageCubit.loadingMore)
                              ? LoadingSkeletonEffect.home()
                              : state is HomePageError
                              ? RefreshIndicator(
                                onRefresh: () async {
                                  homePageCubit.refetchData();
                                },
                                child: SingleChildScrollView(
                                  physics: AlwaysScrollableScrollPhysics(),
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: media(context).height * 0.300,
                                      ),
                                      Align(
                                        alignment: Alignment.center,
                                        child: Icon(
                                          connectedToNetwork ?? false
                                              ? Icons.refresh
                                              : Icons.wifi,
                                          color: AppColor.scondaryColor,
                                          size:
                                              connectedToNetwork ?? false
                                                  ? 25.w
                                                  : 50.w,
                                        ),
                                      ),
                                      SizedBox(height: 10.h),
                                      connectedToNetwork ?? false
                                          ? SizedBox()
                                          : Text(
                                            'Check Your Internet Connection',
                                            style: customStyle(
                                              AppColor.appColor,
                                              16.sp,
                                              FontWeight.w400,
                                            ),
                                          ),
                                      SizedBox(height: 3.h),
                                      Text(
                                        'Swipe Down To Refresh',
                                        style: customStyle(
                                          AppColor.appColor,
                                          16.sp,
                                          FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                              : Padding(
                                padding: EdgeInsets.all(10.0.w),
                                child:
                                    homePageCubit
                                                .home
                                                ?.characters
                                                ?.results
                                                ?.isEmpty ??
                                            true
                                        ? Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                              height:
                                                  media(context).height * 0.15,
                                            ),
                                            Image.asset(
                                              Assets.of(context).icon.morty_png,
                                              width: media(context).width * 0.5,
                                            ),
                                            SizedBox(height: 8.h),
                                            Text(
                                              'No Elements',
                                              textAlign: TextAlign.center,
                                              style: customStyle(
                                                AppColor.darkText,
                                                16.sp,
                                                FontWeight.w700,
                                              ),
                                            ),
                                          ],
                                        )
                                        : Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Characters :',
                                              style: customStyle(
                                                AppTheme.text,
                                                18.sp,
                                                FontWeight.w500,
                                              ),
                                            ),
                                            // SizedBox(height: 10.h),
                                            Expanded(
                                              child: RefreshIndicator(
                                                onRefresh: () async {
                                                  homePageCubit.refetchData();
                                                },
                                                child: ListView.builder(
                                                  controller:
                                                      homePageCubit
                                                          .scrollController,
                                                  itemCount:
                                                      (homePageCubit
                                                                      .home
                                                                      ?.characters
                                                                      ?.results
                                                                      ?.length ??
                                                                  0) >
                                                              0
                                                          ? ((homePageCubit
                                                                      .home
                                                                      ?.characters
                                                                      ?.results
                                                                      ?.length ??
                                                                  0) +
                                                              1)
                                                          : 0,

                                                  itemBuilder:
                                                      (context, index) =>
                                                          index ==
                                                                  ((homePageCubit
                                                                          .home
                                                                          ?.characters
                                                                          ?.results
                                                                          ?.length ??
                                                                      0))
                                                              ? Center(
                                                                child:
                                                                    homePageCubit
                                                                            .loadingMore
                                                                        ? CupertinoActivityIndicator(
                                                                          color:
                                                                              AppColor.appColor,
                                                                        )
                                                                        : SizedBox(),
                                                              )
                                                              : CharectersWidget(
                                                                results:
                                                                    homePageCubit
                                                                        .home
                                                                        ?.characters
                                                                        ?.results?[index]!,
                                                                homePageCubit:
                                                                    homePageCubit,
                                                              ),
                                                ),
                                              ),
                                            ),
                                            // SizedBox(height: 100.h),
                                          ],
                                        ),
                              );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
