import 'package:get_it/get_it.dart';
import 'package:repository_patterns_di/data_source/local/local_data_source.dart';
import 'package:repository_patterns_di/data_source/remote/remote_data_source.dart';
import 'package:repository_patterns_di/repository/user_repository.dart';

final getIt = GetIt.instance;

void initModule() {
  // Father
  getIt.registerLazySingleton<RemoteDataSource>(() => RemoteDataSource());
  // Mother
  getIt.registerLazySingleton<LocalDataSource>(() => LocalDataSource());
  //child - UserRepository
  getIt.registerLazySingleton<UserRepository>(
    () => UserRepository(remoteDataSource: getIt(), localDataSource: getIt()),
  );
}
