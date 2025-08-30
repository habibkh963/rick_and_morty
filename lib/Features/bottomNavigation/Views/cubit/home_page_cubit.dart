import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import 'package:flutter/material.dart';

import '../../../../Shared/Function/check_connectivity.dart';

import '../../../../Shared/model/error_message.dart';
import '../../Model/Home_page_model.dart' as models;
import '../../Model/sources/character_api_service.dart';

part 'home_page_state.dart';

class HomePageCubit extends Cubit<HomePageState> {
  HomePageCubit(this.context) : super(HomePageInitial()) {
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 500) {
        log('message');
        _loadMore();
      }
    });
  }

  // FetchMore? _fetchMore;
  // VoidCallback? _refetch;
  bool _isLoadingMore = false;
  get scrollController => _scrollController;
  // get refetchFunction => _refetch;
  // set setRefetchFunction(refetchmore) => _refetch = refetchmore;

  // get fetchMoreFunction => _fetchMore;
  // set setFetchMoreFunction(fetchmore) => _fetchMore = fetchmore;
  get loadingMore => _isLoadingMore;

  refetchData() {
    currentPage = 1;
    getCharacters();
  }

  void _loadMore() async {
    if (_isLoadingMore) return;
    log("Loading more characters");
    _isLoadingMore = true;
    emit(HomePageLoading());

    final result = await CharacterApiService.getCharacters(
      page: currentPage + 1,
    );

    result.fold(
      (error) {
        _isLoadingMore = false;
        emit(HomePageError());
      },
      (newHome) {
        currentPage++;
        if (home?.characters?.results != null &&
            newHome.characters?.results != null) {
          home!.characters!.results!.addAll(newHome.characters!.results!);
        }
        _isLoadingMore = false;
        emit(HomePageSuccess());
      },
    );
  }

  final ScrollController _scrollController = ScrollController();
  int currentPage = 1;

  BuildContext context;

  bool connectedToNetwork = true;
  int page = 0;
  models.Home? home;
  Color checkCharecterStatus(sw) {
    switch (sw) {
      case 'Alive':
        return Colors.green;
      case 'Dead':
        return Colors.red;
      case 'unknown':
        return Colors.amber;
      default:
        return Colors.amber;
    }
  }

  parseData(Map<String, dynamic> data) {
    bool firstTime = currentPage == 1;
    if (firstTime) {
      emit(HomePageInitial());
      emit(HomePageLoading());
      home = models.Home.fromJson(data);
      emit(HomePageInitial());
    } else {
      emit(HomePageInitial());
      emit(HomePageLoading());
      models.Home newhome = models.Home.fromJson(data);
      home?.characters?.results?.addAll(newhome?.characters?.results ?? []);
      emit(HomePageInitial());
    }
  }

  Future<void> getCharacters({String? name}) async {
    emit(HomePageInitial());
    emit(HomePageLoading());

    final result = await CharacterApiService.getCharacters(
      page: currentPage,
      name: name,
    );

    result.fold(
      (error) async {
        if (error is ErrorMessage) {
          // showCustomSnackBar(context, error.message);
        } else {
          connectedToNetwork = await checkConnectivityStatus();
          if (!connectedToNetwork) {
            // showCustomSnackBar(context, 'No internet connection');
          }
        }
        emit(HomePageError());
      },
      (r) {
        home = r;
        emit(HomePageSuccess());
      },
    );
  }

  Future<void> searchCharacters(String name) async {
    emit(HomePageInitial());
    emit(HomePageLoading());

    final result = await CharacterApiService.searchCharacters(name);

    result.fold(
      (error) {
        if (error is ErrorMessage) {
          // showCustomSnackBar(context, error.message);
        }
        emit(HomePageError());
      },
      (characters) {
        // Update home with search results
        if (home?.characters == null) {
          home = models.Home(
            characters: models.Characters(results: characters),
          );
        } else {
          home!.characters!.results = characters;
        }
        emit(HomePageSuccess());
      },
    );
  }
}
