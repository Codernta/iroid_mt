import 'package:equatable/equatable.dart';

abstract class HomeDesignEvent extends Equatable {
  const HomeDesignEvent();
}

class FetchHomeDesignData extends HomeDesignEvent {
  @override
  List<Object?> get props => [];
}