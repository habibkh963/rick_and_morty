import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:meta/meta.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

import '../../../../Shared/Data/local/cache_helper.dart';
import '../../../../main.dart';

part 'bottom_nav_bar_state.dart';

class BottomNavBarCubit extends Cubit<BottomNavBarState> {
  BottomNavBarCubit() : super(BottomNavBarInitial()) {}

  PersistentTabController persistentTabController = PersistentTabController(
    initialIndex: 0,
    historyLength: 0,
    clearHistoryOnInitialIndex: true,
  );
  int currentIndex = 0;

  void changeIndex(int index) {
    currentIndex = index;
    persistentTabController.jumpToTab(index);
    emit(AppChangeBottomNavBarState());
  }

  @override
  Future<void> close() {
    // _sub?.cancel();
    return super.close();
  }
}
