import 'package:sample/data/models/meal_model.dart';

class FavoriteState {
  final List<Meal> favorites;
  final bool isLoading;
  final String? error;

  FavoriteState({
    required this.favorites,
    this.isLoading = false,
    this.error,
  });

  FavoriteState copyWith({
    List<Meal>? favorites,
    bool? isLoading,
    String? error,
  }) {
    return FavoriteState(
      favorites: favorites ?? this.favorites,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}