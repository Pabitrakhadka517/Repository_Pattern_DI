// user lai add garne and user le view garne kaam garne file ho yo

import 'package:repository_patterns_di/model/user.dart';

class LocalDataSource {
  List<User> lstUsers = [
    User(id: 1, fname: "LocalRam", age: 25),
    User(id: 2, fname: "Local Shyam", age: 30),
  ];

  bool addUser(User user) {
    // local database (Hive/ObjectBox/SQLite) ma data add garne kaam garne thau ho yo
    lstUsers.add(user);
    return true;
  }

  List<User> getAllUser() {
    return lstUsers;
  }
}
