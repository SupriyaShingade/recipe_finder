import 'package:sample/data/models/meal_model.dart';
import 'package:sample/data/models/meal_details_model.dart';
import 'package:sample/service/sample_service.dart';
import 'meal_repository.dart';

class MealRepositoryImpl implements MealRepository {
  @override
  Future<List<Meal>> fetchMealsByCategory(String categoryName) {
    return ApiService.fetchMealsByCategory(categoryName);
  }

  @override
  Future<List<Meal>> searchMeals(String query) {
    return ApiService.searchMeals(query);
  }

  @override
  Future<MealDetail> fetchMealDetail(String mealId) {
    return ApiService.fetchMealDetail(mealId);
  }
} 