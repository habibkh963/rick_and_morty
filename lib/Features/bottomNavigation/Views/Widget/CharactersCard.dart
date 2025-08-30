import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../Shared/Widget/animated_favorite_button.dart';
import '../../../../Shared/Widget/animated_toast.dart';
import '../../../../Shared/model/character_model.dart';
import '../../../../Shared/styles/Text_styles.dart';
import '../../../../Shared/styles/color.dart';
import '../../Model/Home_page_model.dart' as models;
import '../cubit/favorites_cubit.dart';
import '../cubit/home_page_cubit.dart';

class CharectersWidget extends StatelessWidget {
  const CharectersWidget({
    super.key,
    required this.results,
    required this.homePageCubit,
  });
  // final Results? results;
  final models.Results? results;
  final HomePageCubit homePageCubit;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16.w),
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(color: AppTheme.border),
        color: AppColor.darkSurface.withOpacity(0.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Column(
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundImage: CachedNetworkImageProvider(
                        results?.image ?? '',
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Row(
                      children: [
                        SizedBox(width: 10.w),
                        CircleAvatar(
                          radius: 5.w,
                          backgroundColor: homePageCubit.checkCharecterStatus(
                            results?.status ?? '',
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: Text(
                            results?.status ?? '',
                            style: customStyle(
                              AppTheme.text,
                              14.sp,
                              FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Positioned(
                  top: -8.h,
                  child: BlocBuilder<FavoritesCubit, FavoritesState>(
                    builder: (context, favState) {
                      final isFavorite = context
                          .read<FavoritesCubit>()
                          .isFavorite(results?.id ?? 0);
                      return AnimatedFavoriteButton(
                        isFavorite: isFavorite,
                        size: 40.w,
                        iconColor: isFavorite ? Colors.red : Colors.white,
                        onPressed: () {
                          if (results != null) {
                            final character = CharacterModel(
                              id: results!.id ?? 0,
                              name: results!.name ?? '',
                              image: results!.image ?? '',
                              gender: results!.gender ?? '',
                              status: results!.status ?? '',
                              locationName: results!.location?.name ?? '',
                              addedAt: DateTime.now(),
                            );

                            if (isFavorite) {
                              context
                                  .read<FavoritesCubit>()
                                  .removeFromFavorites(character.id);

                              showAnimatedToast(
                                context,
                                message:
                                    '${results!.name} removed from favorites',
                                icon: Icons.favorite_border,
                                backgroundColor: Colors.orange,
                              );
                            } else {
                              context.read<FavoritesCubit>().addToFavorites(
                                character,
                              );

                              showAnimatedToast(
                                context,
                                message: '${results!.name} added to favorites',
                                icon: Icons.favorite,
                                backgroundColor: Colors.green,
                              );
                            }
                          }
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: 25.h),
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  results?.name ?? '',
                  style: customStyle(AppTheme.text, 18.sp, FontWeight.bold),
                ),

                SizedBox(height: 10.w),
                Text(
                  'Last known location:',
                  style: customStyle(
                    AppTheme.textSecondary,
                    16.sp,
                    FontWeight.w500,
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  results?.location?.name ?? '',
                  style: customStyle(AppTheme.text, 14.sp, FontWeight.w500),
                ),
                SizedBox(height: 10.h),
                Text(
                  'Gender :',
                  style: customStyle(
                    AppTheme.textSecondary,
                    16.sp,
                    FontWeight.w500,
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  results?.gender ?? '',
                  style: customStyle(AppTheme.text, 14.sp, FontWeight.w500),
                ),
                SizedBox(height: 10.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
