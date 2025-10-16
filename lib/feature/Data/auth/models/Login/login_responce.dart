import 'package:ecommerce_app/core/models/UserModel.dart';

class LoginResponce {
  final String? message;
  final AuthModel? authModel;
  final String? token;

  const LoginResponce({this.message, this.authModel, this.token});


factory LoginResponce.fromJson(Map<String, dynamic> json) => LoginResponce(
  message: json['message'] as String?,
  authModel: json['user'] != null
      ? AuthModel.fromJson(json['user'] as Map<String, dynamic>)
      : null,
  token: json['token'] as String?,
);


  Map<String, dynamic> toJson() => {
    'message': message,
    'authModel': authModel?.toJson(),
    'token': token,
  };
}


  // factory LoginResponce.fromJson(Map<String, dynamic> json) => LoginResponce(
  //   message: json['message'] as String?,
  //   authModel: AuthModel.fromJson(json['authModel'] as Map<String, dynamic>),
  //   token: json['token'] as String?,
  // );
