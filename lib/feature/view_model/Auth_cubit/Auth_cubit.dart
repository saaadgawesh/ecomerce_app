import 'package:ecommerce_app/feature/Data/auth/datasources/local/Auth_Shared_Local_Data_Source.dart';
import 'package:ecommerce_app/feature/Data/auth/datasources/remote/Auth_api_remote_data_source.dart';
import 'package:ecommerce_app/feature/Data/auth/models/Login/Login_Request.dart';
import 'package:ecommerce_app/feature/Data/auth/models/Register/Register_Request.dart';
import 'package:ecommerce_app/feature/Data/auth/repository/Auth_repository_impl.dart';
import 'package:ecommerce_app/feature/view_model/Auth_cubit/Auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial()) {
    _authRepositoryImpl = AuthRepositoryImpl(
      AuthApiRemoteDataSource(),
      AuthSharedLocalDataSource(),
    );
  }
  late final AuthRepositoryImpl _authRepositoryImpl;
  Future<void> register(RegisterRequest request) async {
    emit(registerLoading());
    try {
      await _authRepositoryImpl.register(request);
      emit(registerSuccess());
    } catch (e) {
      emit(registerError(e.toString()));
    }
  }

  Future<void> login(LoginRequest request) async {
    try {
      await _authRepositoryImpl.login(request);
      emit(loginSuccess());
    } catch (e) {
      emit(loginError(e.toString()));
    }
  }
}
