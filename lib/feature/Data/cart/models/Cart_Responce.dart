import 'package:ecommerce_app/feature/Data/cart/models/CartModel.dart';

class CartResponce {
  final String status;
  final int numOfCartItems;
  final String cartId;
  final CartModel cartModelCartModel;

  const CartResponce({
    required this.status,
    required this.numOfCartItems,
    required this.cartId,
    required this.cartModelCartModel,
  });

  factory CartResponce.fromJson(Map<String, dynamic> json) => CartResponce(
    status: json['status'] as String,
    numOfCartItems: json['numOfCartItems'] as int,
    cartId: json['cartId'] as String,
    cartModelCartModel: CartModel.fromJson(
      json['cartModelCartModel'] as Map<String, dynamic>,
    ),
  );
}
