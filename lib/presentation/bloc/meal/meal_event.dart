abstract class MealEvent {}
class FetchMealsEvent extends MealEvent {
  final String categoryName;
  FetchMealsEvent(this.categoryName);
}