// Basic failure class for error handling
abstract class Failure {
  final String message;
  const Failure(this.message);
}

class ServerFailure extends Failure {
  ServerFailure({String message = 'Server error'}) : super(message);
}

class CacheFailure extends Failure {
  CacheFailure({String message = 'Cache error'}) : super(message);
}