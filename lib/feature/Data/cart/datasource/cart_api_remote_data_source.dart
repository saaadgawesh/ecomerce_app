import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/constants/Exceptoins/Exceptions.dart';
import 'package:ecommerce_app/core/constants/apiConstant/apiconstant.dart';
import 'package:ecommerce_app/feature/Data/cart/datasource/cart_remote_data_source.dart';
import 'package:ecommerce_app/feature/Data/cart/models/Cart_Responce.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CartRemoteDataSource)
class CartApiRemoteDataSource implements CartRemoteDataSource {
  final Dio dio;

  CartApiRemoteDataSource(this.dio);

  /************************************* add to cart      */
  @override
  Future<void> addtocart(String productId) async {
    try {
      await dio.post(Apiconstant.cartEndpoint, data: {"productId": productId});
    } catch (e) {
      String? message;
      if (e is DioException) {
        e.response?.data['message'];
      }
      throw RemoteException(message: message ?? 'failed to add cart');
    }
  }
  /*********************************************delete from cart */

  @override
  Future<CartResponce> deletefromcart(String productId) async {
    try {
      final res = await dio.delete("${Apiconstant.cartEndpoint}/${productId}");
      return CartResponce.fromJson(res.data);
    } catch (e) {
      String? message;
      if (e is DioException) {
        e.response?.data['message'];
      }
      throw RemoteException(message: message ?? 'failed to delete cart');
    }
  }
  /***************************************get cart */

  @override
  Future<CartResponce> getcart() async {
    try {
      final res = await dio.get(Apiconstant.cartEndpoint);

      return CartResponce.fromJson(res.data);
    } catch (e) {
      print(e);
      String? message;
      if (e is DioException) {
        e.response?.data['message'];
      }

      throw RemoteException(message: message ?? 'failed to get cart');
    }
  }

  /***************************************update cart */
  @override
  Future<CartResponce> updatecart(String productId, int quantity) async {
    try {
      final res = await dio.put(
        "${Apiconstant.cartEndpoint}/${productId}",
        data: {"count": productId},
      );
      return CartResponce.fromJson(res.data);
    } catch (e) {
      String? message;
      if (e is DioException) {
        e.response?.data['message'];
      }
      throw RemoteException(message: message ?? 'failed to updated cart');
    }
  }
}
