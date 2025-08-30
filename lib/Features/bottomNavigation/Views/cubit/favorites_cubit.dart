import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../../../Shared/Data/local/hive_service.dart';
import '../../../../Shared/model/character_model.dart';

part 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit() : super(FavoritesInitial());

  List<CharacterModel> _favorites = [];

  List<CharacterModel> get favorites => _favorites;

  Future<void> loadFavorites() async {
    emit(FavoritesLoading());
    try {
      _favorites = HiveService.getAllFavorites();
      emit(FavoritesLoaded(_favorites));
    } catch (e) {
      emit(FavoritesError('Failed to load favorites'));
    }
  }

  Future<void> addToFavorites(CharacterModel character) async {
    try {
      await HiveService.addToFavorites(character);
      _favorites = HiveService.getAllFavorites();
      emit(FavoritesLoaded(_favorites));
    } catch (e) {
      emit(FavoritesError('Failed to add to favorites'));
    }
  }

  Future<void> removeFromFavorites(int characterId) async {
    try {
      await HiveService.removeFromFavorites(characterId);
      _favorites = HiveService.getAllFavorites();
      emit(FavoritesLoaded(_favorites));
    } catch (e) {
      emit(FavoritesError('Failed to remove from favorites'));
    }
  }

  bool isFavorite(int characterId) {
    return HiveService.isFavorite(characterId);
  }

  Future<void> clearAllFavorites() async {
    try {
      await HiveService.clearAllFavorites();
      _favorites = [];
      emit(FavoritesLoaded(_favorites));
    } catch (e) {
      emit(FavoritesError('Failed to clear favorites'));
    }
  }
}
