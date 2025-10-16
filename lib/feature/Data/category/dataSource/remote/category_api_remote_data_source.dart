import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/constants/Exceptoins/Exceptions.dart';
import 'package:ecommerce_app/core/constants/apiConstant/apiconstant.dart';
import 'package:ecommerce_app/feature/Data/category/dataSource/remote/category_remote_data_source.dart';
import 'package:ecommerce_app/feature/Data/category/model/categories_responce.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CategoryRemoteDataSource)
class CategoryApiRemoteDataSource implements CategoryRemoteDataSource {
  final Dio dio;

  CategoryApiRemoteDataSource({required this.dio});

  @override
  Future<CategoriesResponce> getCategories() async {
    try {
      final responce = await dio.get(Apiconstant.categoriesEndpoint);

      return CategoriesResponce.fromJson(responce.data);
    } catch (e) {
      String? messge;
      if (e is DioException) {
        messge = e.response?.data['messge'];
      }
      throw RemoteException(message: '');
    }
  }
}
