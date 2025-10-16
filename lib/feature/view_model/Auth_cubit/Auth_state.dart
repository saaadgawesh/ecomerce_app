abstract class AuthState {}

class AuthInitial extends AuthState {}

class registerLoading extends AuthState {}

class registerSuccess extends AuthState {}

class registerError extends AuthState {
  final String message;

  registerError(this.message);
}

class loginLoading extends AuthState {}

class loginSuccess extends AuthState {}

class loginError extends AuthState {
  final String message;

  loginError(this.message);
}
