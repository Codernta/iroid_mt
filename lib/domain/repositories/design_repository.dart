import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/design_entity.dart';

abstract class DesignRepository {
  Future<Either<Failure, ScreenDataEntity>> getDesignDetails();
}