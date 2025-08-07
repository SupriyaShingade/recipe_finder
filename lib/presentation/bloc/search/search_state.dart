import 'package:sample/data/models/meal_model.dart';

class SearchState {
  final List<Meal>? results;
  final bool isLoading;
  final String? error;

  SearchState({
    this.results,
    this.isLoading = false,
    this.error,
  });

  SearchState copyWith({
    List<Meal>? results,
    bool? isLoading,
    String? error,
  }) {
    return SearchState(
      results: results ?? this.results,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}