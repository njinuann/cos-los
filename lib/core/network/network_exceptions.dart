// Custom base exception class for network errors
class NetworkException implements Exception {
  final String message;
  final int? statusCode;

  NetworkException(this.message, {this.statusCode});

  @override
  String toString() {
    // return 'Network Exception Occurred. Connect to internet and retry';
    return '';
  }
}

// Exception for network timeout errors
class TimeoutException extends NetworkException {
  TimeoutException(String message) : super(message);
}

// Exception for no internet connection
class NoInternetException extends NetworkException {
  NoInternetException(String message) : super(message);
}

// Exception for server-side errors (5xx)
class ServerException extends NetworkException {
  ServerException(String message, {int? statusCode})
      : super(message, statusCode: statusCode);
}

// Exception for client-side errors (4xx)
class BadRequestException extends NetworkException {
  BadRequestException(String message, {int? statusCode})
      : super(message, statusCode: statusCode);
}

// Exception for unauthorized access (401)
class UnauthorizedException extends NetworkException {
  UnauthorizedException(String message) : super(message);
}

// Exception for unauthorized access (404)
class NotFoundException extends NetworkException {
  NotFoundException(String message) : super(message);
}

// Exception for forbidden access (403)
class ForbiddenException extends NetworkException {
  ForbiddenException(String message) : super(message);
}

// Exception for handling other unexpected network errors
class UnknownNetworkException extends NetworkException {
  UnknownNetworkException(String message) : super(message);
}
