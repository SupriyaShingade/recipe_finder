import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sample/presentation/bloc/meal/meal_event.dart';
import 'package:sample/presentation/bloc/meal/meal_state.dart';
import 'package:sample/repositories/meal_repository.dart';

class MealBloc extends Bloc<MealEvent, MealState> {
  final MealRepository mealRepository;

  MealBloc({required this.mealRepository}) : super(MealState(isLoading: false)) {
    on<FetchMealsEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true, error: null));
      try {
        final meals = await mealRepository.fetchMealsByCategory(event.categoryName);
        emit(state.copyWith(meals: meals, isLoading: false));
      } catch (e) {
        emit(state.copyWith(error: e.toString(), isLoading: false));
      }
    });
  }
}