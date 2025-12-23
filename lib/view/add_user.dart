import 'package:repository_patterns_di/di/di.dart';
import 'package:repository_patterns_di/model/user.dart';
import 'package:repository_patterns_di/repository/user_repository.dart';

void main() {
  initModule();
  User user = User(id: 4, fname: "New User", age: 28);

  UserRepository userRepository = getIt<UserRepository>();
  userRepository.addUser(user);

  // display all users
  print(userRepository.getAllUser());
}
