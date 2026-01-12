import 'package:dartz/dartz.dart';

import '../../core/error/exceptions.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/design_entity.dart';
import '../../domain/repositories/design_repository.dart';
import '../datasources/design_remote_data_source.dart';

class DesignRepositoryImpl implements DesignRepository {
  final DesignRemoteDataSource remoteDataSource;

  DesignRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, ScreenDataEntity>> getDesignDetails() async {
    try {
      final remoteData = await remoteDataSource.getDesignDetails();
      return Right(remoteData);
    } on ServerException {
      return Left(ServerFailure());
    }
    // Add other exception handling (e.g., NetworkException, CacheException) here
  }
}