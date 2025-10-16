import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/constants/Exceptoins/Exceptions.dart';
import 'package:ecommerce_app/feature/Data/product/domain/entity/product_entity.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<ProductEntity>>> getproduct();
}
