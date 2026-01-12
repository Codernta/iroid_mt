import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/error/failures.dart';
import '../../domain/usecases/get_design_details.dart';

import 'home_design_event.dart';
import 'home_design_state.dart';

class HomeDesignBloc extends Bloc<HomeDesignEvent, HomeDesignState> {
  final GetDesignDetails getDesignDetails;

  HomeDesignBloc({required this.getDesignDetails})
      : super(HomeDesignInitial()) {
    on<FetchHomeDesignData>(_onFetchHomeDesignData);
  }

  void _onFetchHomeDesignData(
      FetchHomeDesignData event, Emitter<HomeDesignState> emit) async {
    emit(HomeDesignLoading());

    final failureOrData = await getDesignDetails(NoParams());

    await failureOrData.fold(
          (failure) async => emit(HomeDesignError(message: _mapFailureToMessage(failure))),
          (data) async => emit(HomeDesignLoaded(screenData: data)),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return 'Server Failure: Failed to load data.';
      case CacheFailure:
        return 'Cache Failure: Data not available locally.';
      default:
        return 'Unexpected Error: Please try again.';
    }
  }
}