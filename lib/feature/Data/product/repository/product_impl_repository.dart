import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/constants/Exceptoins/Exceptions.dart';
import 'package:ecommerce_app/feature/Data/product/dataSource/product_remote_data_source.dart';
import 'package:ecommerce_app/feature/Data/product/domain/entity/product_entity.dart';
import 'package:ecommerce_app/feature/Data/product/domain/mappers/product_mapper.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class ProductImplRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductImplRepository(this.remoteDataSource);

  Future<Either<Failure, List<ProductEntity>>> getProducts({
    String? categoryId,
  }) async {
    try {
      final response = await remoteDataSource.getproduct(categoryId);

      // نحول الريسبونس لليست من ProductEntity
      final products = response.data.map((e) => e.toEntity()).toList();

      return Right(products.cast<ProductEntity>());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
