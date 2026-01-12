import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:iroid_mt/presentation/bloc/home_design_bloc.dart';

import 'data/datasources/design_remote_data_source.dart';
import 'data/repositories/design_repository_impl.dart';
import 'domain/repositories/design_repository.dart';
import 'domain/usecases/get_design_details.dart';



final sl = GetIt.instance;

Future<void> init() async {
  // 1. Presentation - BLoC
  sl.registerFactory(() => HomeDesignBloc(getDesignDetails: sl()));

  // 2. Domain - Use cases
  sl.registerLazySingleton(() => GetDesignDetails(sl()));

  // 3. Domain & Data - Repository
  sl.registerLazySingleton<DesignRepository>(
        () => DesignRepositoryImpl(remoteDataSource: sl()),
  );

  // 4. Data - Data Sources
  sl.registerLazySingleton<DesignRemoteDataSource>(
        () => DesignRemoteDataSourceImpl(client: sl()),
  );

  // 5. External Dependencies
  sl.registerLazySingleton(() => http.Client());
}