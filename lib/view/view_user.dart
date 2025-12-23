import 'package:repository_patterns_di/di/di.dart';
import 'package:repository_patterns_di/model/user.dart';
import 'package:repository_patterns_di/repository/user_repository.dart';

void main() {
  initModule();
  UserRepository userRepository = getIt<UserRepository>();
  List<User> lstUsers = userRepository.getAllUser();
  print(lstUsers);
}
