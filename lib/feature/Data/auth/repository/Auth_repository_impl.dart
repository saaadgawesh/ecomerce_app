import 'package:ecommerce_app/core/models/UserModel.dart';
import 'package:ecommerce_app/feature/Data/auth/datasources/local/Auth_Shared_Local_Data_Source.dart';
import 'package:ecommerce_app/feature/Data/auth/datasources/local/Auth_local_data_source.dart';
import 'package:ecommerce_app/feature/Data/auth/datasources/remote/Auth_remote_data_source.dart';
import 'package:ecommerce_app/feature/Data/auth/models/Login/Login_Request.dart';
import 'package:ecommerce_app/feature/Data/auth/models/Register/Register_Request.dart';
import 'package:ecommerce_app/feature/Data/auth/repository/Auth_repository.dart';

class AuthRepositoryImpl {
  final AuthRemoteDataSource _AuthRemoteDataSource;
  final AuthLocalDataSource _authLocalDataSource;

  AuthRepositoryImpl(this._AuthRemoteDataSource, this._authLocalDataSource);

  @override
  Future<AuthModel> login(LoginRequest request) async {
    final res = await _AuthRemoteDataSource.login(request);
  await AuthLocalDataSource.saveToken( res.token !);
  return res.authModel!;
  }

  @override
  Future<AuthModel> register(RegisterRequest request) async {
    final res = await _AuthRemoteDataSource.register(request);
      await AuthLocalDataSource.saveToken( res.token );
  return res.user;

  }
}
