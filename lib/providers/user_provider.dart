import 'package:flutter/foundation.dart';

class UserProvider extends ChangeNotifier {
  String _role = 'User';

  String get role => _role;

  bool get isAdmin => _role.toLowerCase() == 'admin';

  void setRole(String newRole) {
    if (newRole == 'User' || newRole == 'Admin') {
      _role = newRole;
      notifyListeners();
    }
  }

  void toggleRole() {
    _role = (_role == 'User') ? 'Admin' : 'User';
    notifyListeners();
  }
}
