class AppException implements Exception{
  final Object? error;

  AppException(this.error);

  @override
  String toString() {
    return error.toString();
  }
}