import 'package:equatable/equatable.dart';
import '../../domain/entities/design_entity.dart';

abstract class HomeDesignState extends Equatable {
  const HomeDesignState();

  @override
  List<Object> get props => [];
}

class HomeDesignInitial extends HomeDesignState {}

class HomeDesignLoading extends HomeDesignState {}

class HomeDesignLoaded extends HomeDesignState {
  final ScreenDataEntity screenData;

  const HomeDesignLoaded({required this.screenData});

  @override
  List<Object> get props => [screenData];
}

class HomeDesignError extends HomeDesignState {
  final String message;

  const HomeDesignError({required this.message});

  @override
  List<Object> get props => [message];
}