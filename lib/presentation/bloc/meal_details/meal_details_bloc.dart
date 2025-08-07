import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sample/presentation/bloc/favorite/favorite_bloc.dart';
import 'package:sample/presentation/bloc/favorite/favorite_event.dart';
import 'package:sample/presentation/bloc/meal_details/meal_details_event.dart';
import 'package:sample/presentation/bloc/meal_details/meal_details_state.dart';
import 'package:sample/repositories/meal_repository.dart';

class MealDetailBloc extends Bloc<MealDetailEvent, MealDetailState> {
  final FavoriteBloc favoriteBloc;
  final MealRepository mealRepository;

  MealDetailBloc({required this.favoriteBloc, required this.mealRepository}) : super(MealDetailState(isLoading: false)) {
    on<FetchMealDetailEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true, error: null));
      try {
        final mealDetail = await mealRepository.fetchMealDetail(event.mealId);
        final isFavorite = favoriteBloc.state.favorites.any((m) => m.idMeal == event.mealId);
        emit(state.copyWith(
          mealDetail: mealDetail,
          isLoading: false,
          isFavorite: isFavorite,
        ));
      } catch (e) {
        emit(state.copyWith(error: e.toString(), isLoading: false));
      }
    });

    on<ToggleFavoriteEvent>((event, emit) async {
      favoriteBloc.add(ToggleFavoriteFromListEvent(event.meal));
      emit(state.copyWith(isFavorite: !event.isFavorite));
    });
  }
}
