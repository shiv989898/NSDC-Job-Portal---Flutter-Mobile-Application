import 'package:flutter/foundation.dart';
import '../models/job.dart';
import '../services/database_service.dart';

class JobProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService.instance;
  List<Job> _jobs = [];
  bool _isLoading = false;

  List<Job> get jobs => _jobs;
  bool get isLoading => _isLoading;

  Future<void> loadJobs() async {
    _isLoading = true;
    notifyListeners();

    try {
      _jobs = _db.getAllJobs();
    } catch (e) {
      debugPrint('Error loading jobs: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Job? getJobById(String jobId) {
    return _db.getJobById(jobId);
  }
}
