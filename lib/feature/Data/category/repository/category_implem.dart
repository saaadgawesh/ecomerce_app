import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/constants/Exceptoins/Exceptions.dart';
import 'package:ecommerce_app/feature/Data/category/dataSource/remote/category_remote_data_source.dart';
import 'package:ecommerce_app/feature/Data/category/domain/entities/category.dart';
import 'package:ecommerce_app/feature/Data/category/repository/category_repository.dart';
import 'package:ecommerce_app/feature/Data/category/mappers/category_mapper.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CategoryRepository)
class CategoryRepoImpl implements CategoryRepository {
  final CategoryRemoteDataSource _remoteDataSource;
  CategoryRepoImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, List<Category>>> getCategories() async {
    try {
      final response = await _remoteDataSource.getCategories();

      return Right(
        response.categories
            .map((categoryModel) => categoryModel.toEntity)
            .toList(),
      );
    } on RemoteException catch (exception) {
      return Left(ServerFailure(exception.message));
    } catch (e) {
      return Left(NetworkFailure(e.toString()));
    }
  }
}
