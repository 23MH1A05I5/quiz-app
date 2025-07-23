import 'package:adv_quiz/data/local_data.dart';
import 'package:adv_quiz/models/user_model.dart';


class AuthService {
  static User? _currentUser;
  
  static User? get currentUser => _currentUser;
  
  static bool register(String username, String password) {
    if (LocalData.users.any((u) => u.username == username)) {
      return false;
    }
    LocalData.users.add(User(username: username, password: password));
    return true;
  }
  
  static bool login(String username, String password) {
    final user = LocalData.users.firstWhere(
      (u) => u.username == username && u.password == password,
      orElse: () => User(username: '', password: ''),
    );
    if (user.username.isNotEmpty) {
      _currentUser = user;
      return true;
    }
    return false;
  }
  
  static void logout() {
    _currentUser = null;
  }
}