import 'package:sample/data/models/category_model.dart';

class CategoryState {
  final List<Category>? categories;
  final bool isLoading;
  final String? error;

  CategoryState({
    this.categories,
    this.isLoading = false,
    this.error,
  });

  CategoryState copyWith({
    List<Category>? categories,
    bool? isLoading,
    String? error,
  }) {
    return CategoryState(
      categories: categories ?? this.categories,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}
