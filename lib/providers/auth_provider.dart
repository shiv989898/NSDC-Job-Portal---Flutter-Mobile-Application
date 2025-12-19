import 'package:flutter/foundation.dart';
import '../models/student.dart';
import '../models/nsdc.dart';

enum UserRole { nsdc, student, none }

class AuthProvider extends ChangeNotifier {
  UserRole _currentRole = UserRole.none;
  String? _currentUserId;
  Student? _currentStudent;
  NSDC? _currentNSDC;

  UserRole get currentRole => _currentRole;
  String? get currentUserId => _currentUserId;
  Student? get currentStudent => _currentStudent;
  NSDC? get currentNSDC => _currentNSDC;
  bool get isLoggedIn => _currentRole != UserRole.none;

  void loginAsStudent(Student student) {
    _currentRole = UserRole.student;
    _currentUserId = student.phoneNumber;
    _currentStudent = student;
    _currentNSDC = null;
    notifyListeners();
  }

  void loginAsNSDC(NSDC nsdc) {
    _currentRole = UserRole.nsdc;
    _currentUserId = nsdc.nsdcId;
    _currentNSDC = nsdc;
    _currentStudent = null;
    notifyListeners();
  }

  void logout() {
    _currentRole = UserRole.none;
    _currentUserId = null;
    _currentStudent = null;
    _currentNSDC = null;
    notifyListeners();
  }

  void updateStudent(Student student) {
    _currentStudent = student;
    notifyListeners();
  }
}
