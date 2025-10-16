import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/constants/Exceptoins/Exceptions.dart';
import 'package:ecommerce_app/feature/Data/category/domain/entities/category.dart';
import 'package:ecommerce_app/feature/Data/category/repository/category_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetCategories {
  final CategoryRepository repository;
  GetCategories(this.repository);

  Future<Either<Failure, List<Category>>> call() => repository.getCategories();
}
