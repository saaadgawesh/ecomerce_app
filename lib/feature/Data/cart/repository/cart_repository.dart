import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/constants/Exceptoins/Exceptions.dart';
import 'package:ecommerce_app/feature/Data/cart/domain/entity/Cart_Model_Entity.dart';

abstract class CartRepository {
  Future<Either<Failure, CartModelEntity>> getcart();
  Future<Either<Failure, CartModelEntity>> deletecart(String productId);
  Future<Either<Failure, CartModelEntity>> updatecart(
    String productId,
    int quantity,
  );
  Future<Either<Failure, void>> addcart(String productId);
}
