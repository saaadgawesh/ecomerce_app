import 'package:ecommerce_app/feature/Data/category/domain/entities/category.dart';

abstract class CategoryState {}

class CategoryInitial extends CategoryState {}

class Categoryloading extends CategoryState {}

class CategorySuccess extends CategoryState {
  final List<Category> categories;

  CategorySuccess(this.categories);
}

class CategoryError extends CategoryState {
  final String? message;
  CategoryError(this.message);
}
