import 'package:flutter/foundation.dart';
import '../models/nsdc.dart';
import '../services/database_service.dart';

class NSDCProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService.instance;
  List<NSDC> _nsdcs = [];
  bool _isLoading = false;

  List<NSDC> get nsdcs => _nsdcs;
  bool get isLoading => _isLoading;

  Future<void> loadNSDCs() async {
    _isLoading = true;
    notifyListeners();

    try {
      _nsdcs = _db.getAllNSDCs();
    } catch (e) {
      debugPrint('Error loading NSDCs: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  NSDC? getNSDCById(String nsdcId) {
    return _db.getNSDCById(nsdcId);
  }

  Future<void> addNSDC(NSDC nsdc) async {
    await _db.addNSDC(nsdc);
    await loadNSDCs();
  }
}
