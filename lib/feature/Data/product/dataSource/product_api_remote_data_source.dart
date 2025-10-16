import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/constants/apiConstant/apiconstant.dart';
import 'package:ecommerce_app/feature/Data/product/dataSource/product_remote_data_source.dart';
import 'package:ecommerce_app/feature/Data/product/Models/product_responce.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ProductRemoteDataSource)
class ProductApiRemoteDataSource implements ProductRemoteDataSource {
  final Dio dio;

  ProductApiRemoteDataSource(this.dio);

  @override
  Future<ProductResponce> getproduct(String? categoryId) async {
    try {
      final response = await dio.get(
        Apiconstant.productEndpoint,
        queryParameters: {if (categoryId != null) "category": categoryId},
      );

      if (response.statusCode == 200) {
        return ProductResponce.fromJson(response.data);
      } else {
        throw Exception("Failed to load products: ${response.statusCode}");
      }
    } on DioException catch (e) {
      throw Exception("Dio error: ${e.message}");
    } catch (e) {
      throw Exception("Unexpected error: $e");
    }
  }
}
