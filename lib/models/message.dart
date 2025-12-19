import 'package:hive/hive.dart';

part 'message.g.dart';

@HiveType(typeId: 2)
class Message extends HiveObject {
  @HiveField(0)
  String messageId;

  @HiveField(1)
  String from;

  @HiveField(2)
  String to;

  @HiveField(3)
  String text;

  @HiveField(4)
  DateTime timestamp;

  @HiveField(5)
  bool isFromNSDC;

  Message({
    required this.messageId,
    required this.from,
    required this.to,
    required this.text,
    DateTime? timestamp,
    required this.isFromNSDC,
  }) : timestamp = timestamp ?? DateTime.now();

  Map<String, dynamic> toJson() {
    return {
      'messageId': messageId,
      'from': from,
      'to': to,
      'text': text,
      'timestamp': timestamp.toIso8601String(),
      'isFromNSDC': isFromNSDC,
    };
  }

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      messageId: json['messageId'],
      from: json['from'],
      to: json['to'],
      text: json['text'],
      timestamp: DateTime.parse(json['timestamp']),
      isFromNSDC: json['isFromNSDC'],
    );
  }
}
