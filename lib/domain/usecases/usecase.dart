import 'package:dartz/dartz.dart';

import '../../core/error/failures.dart';



abstract class UseCase<R, P> {
  Future<Either<Failure, R>> call(P params);
}

