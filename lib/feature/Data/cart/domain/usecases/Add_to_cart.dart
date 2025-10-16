import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/constants/Exceptoins/Exceptions.dart';
import 'package:ecommerce_app/feature/Data/cart/repository/cart_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AddToCart {
  final CartRepository _cartRepository;

  AddToCart(this._cartRepository);

  Future<Either<Failure, void>> call(String productId) =>
      _cartRepository.addcart(productId);
}
