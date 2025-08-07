import 'package:sample/data/models/meal_model.dart';

abstract class FavoriteEvent {}
class LoadFavoritesEvent extends FavoriteEvent {}
class ToggleFavoriteFromListEvent extends FavoriteEvent {
  final Meal meal;
  ToggleFavoriteFromListEvent(this.meal);
}
