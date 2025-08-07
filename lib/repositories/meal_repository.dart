import 'package:sample/data/models/meal_model.dart';
import 'package:sample/data/models/meal_details_model.dart';

abstract class MealRepository {
  Future<List<Meal>> fetchMealsByCategory(String categoryName);
  Future<List<Meal>> searchMeals(String query);
  Future<MealDetail> fetchMealDetail(String mealId);
}
