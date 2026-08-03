abstract class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => message;
}

class NetworkException extends AppException {
  const NetworkException([super.message = 'Network request failed.']);
}

class CacheException extends AppException {
  const CacheException([super.message = 'Failed to access local cache.']);
}

class DatabaseException extends AppException {
  const DatabaseException([super.message = 'Database operation failed.']);
}

class ValidationException extends AppException {
  const ValidationException([super.message = 'Validation failed.']);
}

class AuthenticationException extends AppException {
  const AuthenticationException([super.message = 'Authentication failed.']);
}

class UnauthorizedException extends AppException {
  const UnauthorizedException([
    super.message = 'You are not authorized to perform this action.',
  ]);
}

class NotFoundException extends AppException {
  const NotFoundException([
    super.message = 'Requested resource was not found.',
  ]);
}

class UnknownException extends AppException {
  const UnknownException([super.message = 'Something went wrong.']);
}
