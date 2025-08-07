import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sample/presentation/bloc/category/category_event.dart';
import 'package:sample/presentation/bloc/category/category_state.dart';
import 'package:sample/repositories/category_repository.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final CategoryRepository categoryRepository;

  CategoryBloc({required this.categoryRepository}) : super(CategoryState(isLoading: true)) {
    on<FetchCategoriesEvent>((event, emit) async {
      emit(state.copyWith(isLoading: true, error: null));
      try {
        final categories = await categoryRepository.fetchCategories();
        emit(state.copyWith(categories: categories, isLoading: false));
      } catch (e) {
        emit(state.copyWith(error: e.toString(), isLoading: false));
      }
    });
  }
}

