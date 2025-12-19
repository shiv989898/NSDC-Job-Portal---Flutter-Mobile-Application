import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/message.dart';
import '../services/database_service.dart';

class ChatProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService.instance;
  List<Message> _messages = [];
  bool _isLoading = false;

  List<Message> get messages => _messages;
  bool get isLoading => _isLoading;

  Future<void> loadMessages(String userId1, String userId2) async {
    _isLoading = true;
    notifyListeners();

    try {
      _messages = _db.getMessagesBetween(userId1, userId2);
    } catch (e) {
      debugPrint('Error loading messages: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> sendMessage({
    required String from,
    required String to,
    required String text,
    required bool isFromNSDC,
  }) async {
    if (text.trim().isEmpty) return;

    final message = Message(
      messageId: const Uuid().v4(),
      from: from,
      to: to,
      text: text.trim(),
      isFromNSDC: isFromNSDC,
    );

    try {
      await _db.addMessage(message);
      _messages.add(message);
      notifyListeners();
    } catch (e) {
      debugPrint('Error sending message: $e');
    }
  }

  void clearMessages() {
    _messages = [];
    notifyListeners();
  }
}
