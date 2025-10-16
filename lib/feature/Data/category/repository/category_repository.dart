import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/feature/Data/category/domain/entities/category.dart';
import 'package:ecommerce_app/core/constants/Exceptoins/Exceptions.dart';

abstract class CategoryRepository {
  Future<Either<Failure, List<Category>>> getCategories();
}
