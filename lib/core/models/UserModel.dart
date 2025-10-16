class AuthModel {
  final String name;
  final String email;
  final String role;

  const AuthModel({
    required this.name,
    required this.email,
    required this.role,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) => AuthModel(
    name: json['name'] as String,
    email: json['email'] as String,
    role: json['role'] as String,
  );

  Map<String, dynamic> toJson() => {'name': name, 'email': email, 'role': role};
}
