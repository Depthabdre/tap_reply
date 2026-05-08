class ServerException implements Exception {
  final String message;
  ServerException({required this.message});
}

class CacheException implements Exception {
  final String message;
  CacheException({required this.message});
}

class RateLimitException implements Exception {
  final String message;
  RateLimitException({required this.message});
}

class UnknownException implements Exception {
  final String message;
  UnknownException({required this.message});
}
