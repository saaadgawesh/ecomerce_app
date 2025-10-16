import 'package:ecommerce_app/feature/Data/cart/models/Cart_Responce.dart';

abstract class CartRemoteDataSource {
  Future<void> addtocart(String productId);
  Future<CartResponce> updatecart(String productId, int quantity);
  Future<CartResponce> deletefromcart(String productId);
  Future<CartResponce> getcart();
}
