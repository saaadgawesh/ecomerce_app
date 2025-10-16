import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/constants/Exceptoins/Exceptions.dart';
import 'package:ecommerce_app/feature/Data/cart/datasource/cart_remote_data_source.dart';
import 'package:ecommerce_app/feature/Data/cart/domain/entity/Cart_Model_Entity.dart';
import 'package:ecommerce_app/feature/Data/cart/domain/mapper/Cart_Model_Mapper.dart';
import 'package:ecommerce_app/feature/Data/cart/repository/cart_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CartRepository)
class CartRepositoryImpl implements CartRepository {
  final CartRemoteDataSource _cartRemoteDataSource;

  CartRepositoryImpl(this._cartRemoteDataSource);
  @override
  Future<Either<Failure, void>> addcart(String productId) async {
    try {
      await _cartRemoteDataSource.addtocart(productId);
      return right(null);
    } on RemoteException catch (e) {
      return left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, CartModelEntity>> deletecart(String productId) async {
    try {
      final res = await _cartRemoteDataSource.deletefromcart(productId);
      return right(res.cartModelCartModel.toEntity);
    } on RemoteException catch (e) {
      return left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, CartModelEntity>> getcart() async {
    try {
      final res = await _cartRemoteDataSource.getcart();
      return right(res.cartModelCartModel.toEntity);
    } on RemoteException catch (e) {
      return left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, CartModelEntity>> updatecart(
    String productId,
    int quantity,
  ) async {
    try {
      final res = await _cartRemoteDataSource.updatecart(productId, quantity);
      return right(res.cartModelCartModel.toEntity);
    } on RemoteException catch (e) {
      return left(ServerFailure(e.message));
    }
  }
}
