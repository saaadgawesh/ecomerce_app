import 'package:ecommerce_app/feature/Data/category/model/categories_responce.dart';

abstract class CategoryRemoteDataSource {
  Future<CategoriesResponce> getCategories();
}
