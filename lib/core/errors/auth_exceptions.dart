class AuthException implements Exception {
  final String message;
  const AuthException(this.message);

  @override
  String toString() => message;
}

class InvalidCredentialsException extends AuthException {
  const InvalidCredentialsException() : super('Invalid email or password');
}

class NetworkException extends AuthException {
  const NetworkException() : super('Network error. Please try again');
}

class StorageException extends AuthException {
  const StorageException() : super('Unable to save login information');
}