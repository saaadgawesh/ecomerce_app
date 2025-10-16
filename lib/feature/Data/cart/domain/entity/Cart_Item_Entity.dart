import 'package:ecommerce_app/feature/Data/cart/domain/entity/Cart_Product_model_Entity.dart';

class CartItemEntity {
  final int count;
  final String id;
  final CartProductModelEntity product;
  final int price;

  const CartItemEntity({
    required this.count,
    required this.id,
    required this.product,
    required this.price,
  });
}
