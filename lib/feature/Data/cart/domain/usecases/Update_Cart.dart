import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/constants/Exceptoins/Exceptions.dart';
import 'package:ecommerce_app/feature/Data/cart/domain/entity/Cart_Model_Entity.dart';
import 'package:ecommerce_app/feature/Data/cart/repository/cart_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class UpdateCart {
  final CartRepository _cartRepository;

  UpdateCart(this._cartRepository);

  Future<Either<Failure, CartModelEntity>> call(
    String productId,
    int quantity,
  ) => _cartRepository.updatecart(productId, quantity);
}
