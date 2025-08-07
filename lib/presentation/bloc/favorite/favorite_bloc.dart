import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sample/data/models/meal_model.dart';
import 'package:sample/presentation/bloc/favorite/favorite_event.dart';
import 'package:sample/presentation/bloc/favorite/favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  FavoriteBloc() : super(FavoriteState(favorites: [], isLoading: false)) {
    on<LoadFavoritesEvent>((event, emit) {
      emit(state.copyWith(favorites: []));
    });

    on<ToggleFavoriteFromListEvent>((event, emit) {
      final currentFavorites = List<Meal>.from(state.favorites);
      if (currentFavorites.any((m) => m.idMeal == event.meal.idMeal)) {
        currentFavorites.removeWhere((m) => m.idMeal == event.meal.idMeal);
      } else {
        currentFavorites.add(event.meal);
      }
      emit(state.copyWith(favorites: currentFavorites));
    });
  }
}
