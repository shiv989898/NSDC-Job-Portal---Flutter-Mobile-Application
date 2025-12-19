import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/student.dart';
import '../services/database_service.dart';

class StudentProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService.instance;
  List<Student> _students = [];
  bool _isLoading = false;
  String? _error;

  List<Student> get students => _students;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<bool> registerStudent({
    required String fullName,
    required String phoneNumber,
    required String nsdcId,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Check if phone number already exists
      if (_db.isPhoneRegistered(phoneNumber)) {
        _error = 'This phone number is already registered';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      final student = Student(
        studentId: const Uuid().v4(),
        fullName: fullName,
        phoneNumber: phoneNumber,
        nsdcId: nsdcId,
      );

      await _db.addStudent(student);
      await loadStudents();
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Registration failed: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Student? loginStudent(String phoneNumber) {
    return _db.getStudentByPhone(phoneNumber);
  }

  Future<void> loadStudents() async {
    _isLoading = true;
    notifyListeners();

    try {
      _students = _db.getAllStudents();
    } catch (e) {
      debugPrint('Error loading students: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  List<Student> getStudentsByNSDC(String nsdcId) {
    return _db.getStudentsByNSDC(nsdcId);
  }

  Student? getStudentByPhone(String phoneNumber) {
    return _db.getStudentByPhone(phoneNumber);
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
