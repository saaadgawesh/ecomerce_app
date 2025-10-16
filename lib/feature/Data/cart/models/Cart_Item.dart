import 'package:ecommerce_app/feature/Data/cart/models/Cart_Product_Model.dart';

class CartItem {
  final int count;
  final String id;
  final CartProductModel product;
  final int price;

  const CartItem({
    required this.count,
    required this.id,
    required this.product,
    required this.price,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
    count: json['count'] as int,
    id: json['_id'] as String,
    product:
        CartItem.fromJson(json['product'] as Map<String, dynamic>)
            as CartProductModel,
    price: json['price'] as int,
  );
}
