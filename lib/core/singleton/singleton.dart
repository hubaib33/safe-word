import 'package:safe_word/core/enums/enums.dart';

class UserSingleton {
  UserSingleton._interval();
  static final UserSingleton _singleton = UserSingleton._interval();

  factory UserSingleton() {
    return _singleton;
  }

  String? token;
  set setToken(String? token) {
    this.token = token;
  }

  UserRole userRole = UserRole.user;

  UserRole get getUserRole => userRole;

  set setUserRole(UserRole userRole) {
    this.userRole = userRole;
  }

  bool get isUser => userRole == UserRole.user;
}
