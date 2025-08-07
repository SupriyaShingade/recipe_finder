import 'package:sample/data/models/category_model.dart';

abstract class CategoryRepository {
  Future<List<Category>> fetchCategories();
} 