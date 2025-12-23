import 'package:repository_patterns_di/model/user.dart';

class RemoteDataSource {
  List<User> lstUsers = [
    User(id: 1, fname: "Remote Ram", age: 25),
    User(id: 2, fname: "Remote Shyam", age: 30),
    User(id: 3, fname: "Remote Hari", age: 35),
  ];
  bool addUser(User user) {
    // API call garera data add garne kaam garne thau ho yo
    lstUsers.add(user);
    return true;
  }

  List<User> getAllUser() {
    return lstUsers;
  }
}
