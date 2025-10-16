/***********************************************failure*********** */
abstract class Failure {
  final String message;
  const Failure(this.message);
}

class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

/***********************************************remoteException*********** */
abstract class AppException implements Exception {
  final String message;

  AppException({required this.message});
}

class RemoteException extends AppException {
  RemoteException({required super.message});
}

class LocalException extends AppException {
  LocalException({required super.message});
}
