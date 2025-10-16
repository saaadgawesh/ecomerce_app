import 'package:ecommerce_app/feature/Data/auth/models/Login/Login_Request.dart';
import 'package:ecommerce_app/feature/Data/auth/models/Login/login_responce.dart';
import 'package:ecommerce_app/feature/Data/auth/models/Register/Register_Request.dart';
import 'package:ecommerce_app/feature/Data/auth/models/Register/Register_Responce.dart';

abstract class AuthRemoteDataSource {
  Future<RegisterResponce> register(RegisterRequest request);
  Future<LoginResponce> login(LoginRequest request);
}
