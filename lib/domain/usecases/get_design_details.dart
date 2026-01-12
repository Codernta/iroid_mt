import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:iroid_mt/domain/usecases/usecase.dart';

import '../../core/error/failures.dart';
import '../entities/design_entity.dart';
import '../repositories/design_repository.dart';
import '../entities/design_entity.dart';
import '../repositories/design_repository.dart';

class GetDesignDetails implements UseCase<ScreenDataEntity, NoParams> {
  final DesignRepository repository;

  GetDesignDetails(this.repository);

  @override
  Future<Either<Failure, ScreenDataEntity>> call(NoParams params) async {
    return await repository.getDesignDetails();
  }
}

class NoParams extends Equatable {
  @override
  List<Object?> get props => [];
}