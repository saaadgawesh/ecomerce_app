import 'package:ecommerce_app/feature/Data/product/Models/product_responce.dart';

abstract class ProductRemoteDataSource {
  Future<ProductResponce> getproduct(String? categoryId);
}
