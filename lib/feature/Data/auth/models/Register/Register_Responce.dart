import 'package:ecommerce_app/core/models/UserModel.dart';

class RegisterResponce {
  final String message;
  final AuthModel user;
  final String token;

  const RegisterResponce({
    required this.message,
    required this.user,
    required this.token,
  });

  factory RegisterResponce.fromJson(Map<String, dynamic> json) {
    return RegisterResponce(
      message: json['message'] as String,
      user: AuthModel.fromJson(json['user'] as Map<String, dynamic>),
      token: json['token'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'message': message,
    'user': user.toJson(),
    'token': token,
  };
}
