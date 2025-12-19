import 'package:hive/hive.dart';

part 'student.g.dart';

@HiveType(typeId: 1)
class Student extends HiveObject {
  @HiveField(0)
  String studentId;

  @HiveField(1)
  String fullName;

  @HiveField(2)
  String phoneNumber;

  @HiveField(3)
  String nsdcId;

  @HiveField(4)
  DateTime registeredAt;

  @HiveField(5)
  bool isRegistered;

  Student({
    required this.studentId,
    required this.fullName,
    required this.phoneNumber,
    required this.nsdcId,
    DateTime? registeredAt,
    this.isRegistered = true,
  }) : registeredAt = registeredAt ?? DateTime.now();

  Map<String, dynamic> toJson() {
    return {
      'studentId': studentId,
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'nsdcId': nsdcId,
      'registeredAt': registeredAt.toIso8601String(),
      'isRegistered': isRegistered,
    };
  }

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      studentId: json['studentId'],
      fullName: json['fullName'],
      phoneNumber: json['phoneNumber'],
      nsdcId: json['nsdcId'],
      registeredAt: DateTime.parse(json['registeredAt']),
      isRegistered: json['isRegistered'] ?? true,
    );
  }
}
