import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sample/presentation/bloc/search/search_event.dart';
import 'package:sample/presentation/bloc/search/search_state.dart';
import 'package:sample/repositories/meal_repository.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final MealRepository mealRepository;

  SearchBloc({required this.mealRepository}) : super(SearchState(isLoading: false)) {
    on<SearchMealsEvent>((event, emit) async {
      if (event.query.isEmpty) {
        emit(SearchState(results: []));
        return;
      }

      emit(state.copyWith(isLoading: true, error: null));
      try {
        final results = await mealRepository.searchMeals(event.query);
        emit(state.copyWith(results: results, isLoading: false));
      } catch (e) {
        emit(state.copyWith(error: e.toString(), isLoading: false));
      }
    });
  }
}
