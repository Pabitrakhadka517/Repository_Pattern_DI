import 'package:repository_patterns_di/data_source/local/local_data_source.dart';
import 'package:repository_patterns_di/data_source/remote/remote_data_source.dart';
import 'package:repository_patterns_di/model/user.dart';

class UserRepository {
  // check internet connection
  // if connected to internet then fetched from remote else from local

  final RemoteDataSource remoteDataSource;
  final LocalDataSource localDataSource;

  UserRepository({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  bool isNetwork = false;

  bool addUser(User user) {
    // check for internet connection
    if (isNetwork) {
      return remoteDataSource.addUser(user);
    } else {
      return localDataSource.addUser(user);
    }
  }

  List<User> getAllUser() {
    if (isNetwork) {
      return remoteDataSource.getAllUser();
    } else {
      return localDataSource.getAllUser();
    }
  }
}
