import 'package:sample/data/models/category_model.dart';
import 'package:sample/service/sample_service.dart';
import 'category_repository.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  @override
  Future<List<Category>> fetchCategories() {
    return ApiService.fetchCategories();
  }
} 