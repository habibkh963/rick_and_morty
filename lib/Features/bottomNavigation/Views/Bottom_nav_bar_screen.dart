import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:rickandmorty/Shared/themeCubit/theme_cubit.dart';

import '../../../Shared/styles/color.dart';
import '../../../assets/assets.dart';

import 'cubit/bottom_nav_bar_cubit.dart';
import 'cubit/favorites_cubit.dart';
import 'subScreen/Home_page_screen.dart';
import 'subScreen/favorites_screen.dart';

class BottomNavigationBarScreen extends StatelessWidget {
  BottomNavigationBarScreen({super.key});
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => BottomNavBarCubit()),
        BlocProvider(create: (context) => FavoritesCubit()),
      ],
      child: BlocConsumer<BottomNavBarCubit, BottomNavBarState>(
        listener: (BuildContext context, BottomNavBarState state) {},
        builder: (BuildContext context, BottomNavBarState state) {
          BottomNavBarCubit cubit = context.read<BottomNavBarCubit>();

          return WillPopScope(
            onWillPop: () async {
              if (MediaQuery.of(context).viewInsets.bottom > 0) {
                FocusScope.of(context).unfocus(); // closes the keyboard
                return false; // prevent pop
              } else if (cubit.currentIndex == 0) {
                SystemNavigator.pop();
              } else {
                cubit.changeIndex(0);
              }
              return false;
            },
            child: BlocBuilder<ThemeCubit, ThemeState>(
              builder: (context, state) {
                return PersistentTabView(
                  // resizeToAvoidBottomInset: false,
                  onTabChanged: (index) {
                    cubit.changeIndex(index);
                  },

                  tabs: [
                    PersistentTabConfig(
                      screen: HomePageScreen(
                        scaffoldKey: scaffoldKey,
                        bottomNavBarCubit: cubit,
                      ),
                      item: ItemConfig(
                        activeForegroundColor: AppColor.appColor,
                        icon: Opacity(
                          opacity: cubit.currentIndex == 0 ? 1 : 0.5,
                          child: SvgPicture.asset(
                            Assets.of(context).icon.homeactive_svg,
                            width: 35.w,
                          ),
                        ),
                      ),
                    ),

                    PersistentTabConfig(
                      screen: FavoritesScreen(bottomNavBarCubit: cubit),
                      item: ItemConfig(
                        activeForegroundColor: AppColor.appColor,
                        icon: Opacity(
                          opacity: cubit.currentIndex == 1 ? 1 : 0.5,
                          child: Icon(
                            Icons.favorite,
                            size: 30.w,
                            color:
                                cubit.currentIndex == 1
                                    ? AppColor.appColor
                                    : Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ],
                  controller: cubit.persistentTabController,

                  navBarBuilder:
                      (navBarConfig) => Style10BottomNavBar(
                        navBarConfig: navBarConfig,
                        navBarDecoration: NavBarDecoration(
                          color: AppTheme.background,
                        ),
                      ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
