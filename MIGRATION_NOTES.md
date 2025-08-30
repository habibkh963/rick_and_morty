# Migration Notes: GraphQL to REST API

## Overview
This document outlines the changes made to migrate from GraphQL to REST API in the Rick and Morty Flutter app.

## Changes Made

### 1. Dependencies Updated
- Added Hive for local storage: `hive: ^2.2.3`, `hive_flutter: ^1.1.0`
- Added build tools: `hive_generator: ^2.0.1`, `build_runner: ^2.4.7`
- GraphQL dependencies kept but commented out for reference

### 2. API Layer Changes

#### Base URL Configuration
- Updated `lib/Shared/Data/remote/base_url.dart`
- Added REST API base URL: `https://rickandmortyapi.com/api/`
- Commented out GraphQL endpoint

#### New REST API Service
- Created `lib/Features/bottomNavigation/Model/sources/character_api_service.dart`
- Replaces GraphQL queries with REST API calls using Dio
- Supports pagination and search functionality
- Transforms REST API response to match existing model structure

### 3. Data Models

#### Character Model for Hive
- Created `lib/Shared/model/character_model.dart`
- Hive-annotated model for storing favorite characters
- Includes all necessary character properties
- Manual adapter created in `character_model.g.dart`

#### Updated Home Page Model
- Added `id` field to `Results` class
- Updated `fromJson` and `toJson` methods
- Maintains backward compatibility

### 4. State Management

#### Home Page Cubit Updates
- Removed GraphQL-specific code (`FetchMore`, `VoidCallback`, etc.)
- Added `getCharacters()` and `searchCharacters()` methods
- Updated `_loadMore()` method to use REST API pagination
- Maintains existing state management pattern

#### New Favorites Cubit
- Created `lib/Features/bottomNavigation/Views/cubit/favorites_cubit.dart`
- Manages favorite characters using Hive
- Supports add, remove, load, and clear operations
- States: `FavoritesInitial`, `FavoritesLoading`, `FavoritesLoaded`, `FavoritesError`

### 5. Local Storage

#### Hive Service
- Created `lib/Shared/Data/local/hive_service.dart`
- Manages Hive box operations for favorites
- Provides CRUD operations for character favorites
- Handles initialization and cleanup

### 6. UI Changes

#### Bottom Navigation
- Updated `lib/Features/bottomNavigation/Views/Bottom_nav_bar_screen.dart`
- Added Favorites tab with heart icon
- Integrated FavoritesCubit provider

#### New Favorites Screen
- Created `lib/Features/bottomNavigation/Views/subScreen/favorites_screen.dart`
- Displays favorite characters in a list
- Supports remove and clear all operations
- Shows empty state and error handling

#### Updated Character Widget
- Modified `CharectersWidget` in home page screen
- Added favorite button with heart icon
- Integrates with FavoritesCubit for state management
- Visual feedback for favorite status

### 7. Main App Configuration

#### GraphQL Initialization Commented Out
- Updated `lib/main.dart`
- Commented out GraphQL client initialization
- Added Hive service initialization
- Removed GraphQL provider wrapper

## Migration Benefits

1. **Simplified API Integration**: REST API is more straightforward than GraphQL
2. **Better Performance**: Reduced over-fetching and network overhead
3. **Local Storage**: Added favorites functionality with Hive
4. **Maintainability**: Cleaner code structure without GraphQL complexity
5. **User Experience**: Added favorites feature for better user engagement

## Files Modified

### New Files Created:
- `lib/Shared/model/character_model.dart`
- `lib/Shared/model/character_model.g.dart`
- `lib/Shared/Data/local/hive_service.dart`
- `lib/Features/bottomNavigation/Model/sources/character_api_service.dart`
- `lib/Features/bottomNavigation/Views/cubit/favorites_cubit.dart`
- `lib/Features/bottomNavigation/Views/cubit/favorites_state.dart`
- `lib/Features/bottomNavigation/Views/subScreen/favorites_screen.dart`
- `MIGRATION_NOTES.md`

### Files Modified:
- `pubspec.yaml` - Added Hive dependencies
- `lib/Shared/Data/remote/base_url.dart` - Updated API endpoints
- `lib/Features/bottomNavigation/Model/Home_page_model.dart` - Added ID field
- `lib/Features/bottomNavigation/Views/cubit/home_page_cubit.dart` - Replaced GraphQL with REST
- `lib/Features/bottomNavigation/Views/subScreen/Home_page_screen.dart` - Updated UI and removed GraphQL
- `lib/Features/bottomNavigation/Views/Bottom_nav_bar_screen.dart` - Added favorites tab
- `lib/main.dart` - Commented out GraphQL, added Hive initialization

## Notes

- GraphQL code is preserved in comments for reference
- All existing functionality is maintained
- New favorites feature enhances user experience
- REST API provides better performance and simpler integration
- Hive provides efficient local storage for favorites
