import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/constants/Exceptoins/Exceptions.dart';
import 'package:ecommerce_app/feature/Data/product/domain/entity/product_entity.dart';
import 'package:ecommerce_app/feature/Data/product/repository/product_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class GetProduct {
  final ProductRepository _productRepository;

  GetProduct(this._productRepository);
  Future<Either<Failure, List<ProductEntity>>> call() =>
      _productRepository.getproduct();
}
