import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/constants/Exceptoins/Exceptions.dart';
import 'package:ecommerce_app/core/constants/apiConstant/apiconstant.dart';
import 'package:ecommerce_app/feature/Data/auth/datasources/remote/Auth_remote_data_source.dart';
import 'package:ecommerce_app/feature/Data/auth/models/Login/Login_Request.dart';
import 'package:ecommerce_app/feature/Data/auth/models/Login/login_responce.dart';
import 'package:ecommerce_app/feature/Data/auth/models/Register/Register_Request.dart';
import 'package:ecommerce_app/feature/Data/auth/models/Register/Register_Responce.dart';

class AuthApiRemoteDataSource implements AuthRemoteDataSource {
  final Dio _dio = Dio(BaseOptions(baseUrl: Apiconstant.baseUrl));

  @override
  Future<RegisterResponce> register(RegisterRequest request) async {
    try {
      final responce = await _dio.post(
        Apiconstant.RegisterEndpoint,
        data: request.toJson(),
      );

      return RegisterResponce.fromJson(responce.data);
    } catch (e) {
      String? message;
      if (e is DioException) {
        return e.response?.data['message'];
      }
      throw RemoteException(message: message ?? 'remote exception');
    }
  }

  @override
  Future<LoginResponce> login(LoginRequest request) async {
    try {
      print('loading success ');
      final responce = await _dio.post(
        Apiconstant.LoginEndpoint,
        data: request.toJson(),
      );

      return LoginResponce.fromJson(responce.data);
    } catch (e) {
      String? message;
      if (e is DioException) {
        return e.response?.data['message'];
      }
      throw RemoteException(message: message ?? 'remote exception');
    }
  }
}
