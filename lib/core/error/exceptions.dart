class ServerException implements Exception {
  const ServerException([this.message = 'Server error occurred']);

  final String message;

  @override
  String toString() => 'ServerException: $message';
}
