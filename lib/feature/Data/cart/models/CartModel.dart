import 'package:ecommerce_app/feature/Data/cart/models/Cart_Item.dart';

class CartModel {
  final String id;
  final String cartOwner;
  final List<CartItem> products;
  final int totalCartPrice;

  const CartModel({
    required this.id,
    required this.cartOwner,
    required this.products,
    required this.totalCartPrice,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) => CartModel(
    id: json['_id'] as String,
    cartOwner: json['cartOwner'] as String,
    products:
        (json['products'] as List<dynamic>)
            .map((e) => CartItem.fromJson(e as Map<String, dynamic>))
            .toList(),

    totalCartPrice: json['totalCartPrice'] as int,
  );
}
