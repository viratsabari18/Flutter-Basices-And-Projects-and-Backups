
class AppException implements Exception {
  final String message;
  final String prefix;

  AppException(this.message, this.prefix);

  @override
  String toString() {
    return "$prefix$message";
  }
}


class NetworkException extends AppException {
  NetworkException([String message = "Please check your internet connection"])
      : super(message, "Network Error: ");
}

class TimeoutException extends AppException {
  TimeoutException([String message = "Request timed out"])
      : super(message, "Timeout Error: ");
}

class BadRequestException extends AppException {
  BadRequestException([String message = "Invalid request"])
      : super(message, "Bad Request: ");
}


class UnauthorizedException extends AppException {
  UnauthorizedException([String message = "Unauthorized access"])
      : super(message, "Unauthorized: ");
}

class ForbiddenException extends AppException {
  ForbiddenException([String message = "Access forbidden"])
      : super(message, "Forbidden: ");
}


class NotFoundException extends AppException {
  NotFoundException([String message = "Resource not found"])
      : super(message, "Not Found: ");
}


class ServerException extends AppException {
  ServerException([String message = "Internal server error"])
      : super(message, "Server Error: ");
}


class UnknownException extends AppException {
  UnknownException([String message = "Something went wrong"])
      : super(message, "Unknown Error: ");
}
