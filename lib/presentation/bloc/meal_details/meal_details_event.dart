import 'package:sample/data/models/meal_model.dart';

abstract class MealDetailEvent {}
class FetchMealDetailEvent extends MealDetailEvent {
  final String mealId;
  FetchMealDetailEvent(this.mealId);
}

class ToggleFavoriteEvent extends MealDetailEvent {
  final Meal meal;
  final bool isFavorite;
  ToggleFavoriteEvent(this.meal, this.isFavorite);
}