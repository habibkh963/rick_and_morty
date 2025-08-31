import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rickandmorty/Shared/themeCubit/theme_cubit.dart';

import '../../../../Shared/Data/local/hive_service.dart';
import '../../../../Shared/model/character_model.dart';
import '../../../../Shared/styles/color.dart';
import '../../../../Shared/styles/Text_styles.dart';
import '../../../../Shared/Widget/theme_toggle.dart';
import '../../../../Shared/Widget/animated_list_item.dart';
import '../../../../Shared/Widget/animated_toast.dart';
import '../../../../Shared/Widget/animated_favorite_button.dart';
import '../cubit/favorites_cubit.dart';
import '../cubit/bottom_nav_bar_cubit.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key, required this.bottomNavBarCubit});
  final BottomNavBarCubit bottomNavBarCubit;

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  void initState() {
    super.initState();
    context.read<FavoritesCubit>().loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppTheme.background,
          appBar: AppBar(
            title: Text(
              'Favorites',
              style: customStyle(AppTheme.text, 18.sp, FontWeight.w500),
            ),
            backgroundColor: AppTheme.background,
            elevation: 0,
            actions: [
              BlocBuilder<FavoritesCubit, FavoritesState>(
                builder: (context, state) {
                  if (state is FavoritesLoaded && state.favorites.isNotEmpty) {
                    return IconButton(
                      icon: const Icon(Icons.delete_sweep, color: Colors.white),
                      onPressed: () => _showClearDialog(),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
              ThemeToggle(
                size: 35.w,
                iconColor: Colors.white,
                backgroundColor: Colors.transparent,
              ),
              SizedBox(width: 15.w),
            ],
          ),
          body: BlocBuilder<FavoritesCubit, FavoritesState>(
            builder: (context, state) {
              if (state is FavoritesLoading) {
                return const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                );
              } else if (state is FavoritesLoaded) {
                if (state.favorites.isEmpty) {
                  return _buildEmptyState();
                }
                return _buildFavoritesList(state.favorites);
              } else if (state is FavoritesError) {
                return _buildErrorState(state.message);
              }
              return const SizedBox.shrink();
            },
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 80.sp,
            color: AppTheme.text.withOpacity(0.5),
          ),
          SizedBox(height: 16.h),
          Text(
            'No favorites yet',
            style: customStyle(AppTheme.textSecondary, 18.sp, FontWeight.w500),
          ),
          SizedBox(height: 8.h),
          Text(
            'Add characters to your favorites to see them here',
            style: customStyle(
              AppTheme.textSecondary.withOpacity(0.7),
              14.sp,
              FontWeight.normal,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 80.sp,
            color: Colors.red.withOpacity(0.7),
          ),
          SizedBox(height: 16.h),
          Text(
            'Error',
            style: customStyle(AppTheme.text, 18.sp, FontWeight.w500),
          ),
          SizedBox(height: 8.h),
          Text(
            message,
            style: customStyle(
              AppTheme.textSecondary,
              14.sp,
              FontWeight.normal,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16.h),
          ElevatedButton(
            onPressed: () {
              context.read<FavoritesCubit>().loadFavorites();
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildFavoritesList(List<CharacterModel> favorites) {
    return ListView.builder(
      padding: EdgeInsets.all(16.w),
      itemCount: favorites.length,
      itemBuilder: (context, index) {
        final character = favorites[index];
        return AnimatedListItem(
          key: ValueKey(character.id),
          onRemove: () {
            context.read<FavoritesCubit>().removeFromFavorites(character.id);

            showAnimatedToast(
              context,
              message: '${character.name} removed from favorites',
              icon: Icons.favorite_border,
              backgroundColor: Colors.orange,
            );
          },
          child: _buildCharacterCard(character),
        );
      },
    );
  }

  Widget _buildCharacterCard(CharacterModel character) {
    return Card(
      margin: EdgeInsets.only(bottom: 12.h),
      elevation: 4,
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: CachedNetworkImage(
            imageUrl: character.image,
            width: 60.w,
            height: 60.h,
            fit: BoxFit.cover,
            placeholder:
                (context, url) => Container(
                  width: 60.w,
                  height: 60.h,
                  color: Colors.grey[300],
                  child: const Icon(Icons.person),
                ),
            errorWidget:
                (context, url, error) => Container(
                  width: 60.w,
                  height: 60.h,
                  color: Colors.grey[300],
                  child: const Icon(Icons.error),
                ),
          ),
        ),
        title: Text(
          character.name,
          style: customStyle(AppTheme.text, 16.sp, FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 4.h),
            Row(
              children: [
                Container(
                  width: 8.w,
                  height: 8.h,
                  decoration: BoxDecoration(
                    color: _getStatusColor(character.status),
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 8.w),
                Text(
                  character.status,
                  style: customStyle(
                    AppTheme.textSecondary,
                    12.sp,
                    FontWeight.normal,
                  ),
                ),
                SizedBox(width: 16.w),
                Text(
                  character.gender,
                  style: customStyle(
                    AppTheme.textSecondary,
                    12.sp,
                    FontWeight.normal,
                  ),
                ),
              ],
            ),
            SizedBox(height: 4.h),
            Text(
              character.locationName,
              style: customStyle(
                AppTheme.textSecondary,
                12.sp,
                FontWeight.normal,
              ),
            ),
          ],
        ),
        trailing: AnimatedFavoriteButton(
          isFavorite: true,
          size: 24.w,
          iconColor: Colors.red,
          onPressed: () {
            context.read<FavoritesCubit>().removeFromFavorites(character.id);

            showAnimatedToast(
              context,
              message: '${character!.name} removed from favorites',
              icon: Icons.favorite_border,
              backgroundColor: Colors.orange,
            );
          },
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'alive':
        return Colors.green;
      case 'dead':
        return Colors.red;
      case 'unknown':
        return Colors.amber;
      default:
        return Colors.grey;
    }
  }

  void _showClearDialog() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Clear All Favorites'),
            content: const Text(
              'Are you sure you want to remove all favorites?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () {
                  context.read<FavoritesCubit>().clearAllFavorites();
                  Navigator.of(context).pop();

                  showAnimatedToast(
                    context,
                    message: 'All favorites cleared',
                    icon: Icons.delete_sweep,
                    backgroundColor: Colors.red,
                  );
                },
                child: const Text('Clear All'),
              ),
            ],
          ),
    );
  }
}
