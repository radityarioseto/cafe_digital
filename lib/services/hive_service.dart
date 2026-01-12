import 'package:hive/hive.dart';

class HiveService {
  static final Box userBox = Hive.box('users');

  static void saveUser(String username, String password) {
    userBox.put(username, password);
  }

  static bool validateUser(String username, String password) {
    return userBox.get(username) == password;
  }
}
