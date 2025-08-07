import 'package:sample/data/models/meal_details_model.dart';

class MealDetailState {
  final MealDetail? mealDetail;
  final bool isLoading;
  final String? error;
  final bool isFavorite;

  MealDetailState({
    this.mealDetail,
    this.isLoading = false,
    this.error,
    this.isFavorite = false,
  });

  MealDetailState copyWith({
    MealDetail? mealDetail,
    bool? isLoading,
    String? error,
    bool? isFavorite,
  }) {
    return MealDetailState(
      mealDetail: mealDetail ?? this.mealDetail,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}