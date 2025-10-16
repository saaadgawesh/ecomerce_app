import 'package:ecommerce_app/feature/Data/cart/domain/entity/Cart_Item_Entity.dart';

class CartModelEntity {
  final List<CartItemEntity> products;
  final int totalCartPrice;

  const CartModelEntity({required this.products, required this.totalCartPrice});
}
