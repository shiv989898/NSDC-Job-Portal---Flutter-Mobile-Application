import 'package:hive/hive.dart';

part 'nsdc.g.dart';

@HiveType(typeId: 0)
class NSDC extends HiveObject {
  @HiveField(0)
  String nsdcId;

  @HiveField(1)
  String name;

  @HiveField(2)
  String location;

  @HiveField(3)
  DateTime createdAt;

  NSDC({
    required this.nsdcId,
    required this.name,
    required this.location,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() {
    return {
      'nsdcId': nsdcId,
      'name': name,
      'location': location,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory NSDC.fromJson(Map<String, dynamic> json) {
    return NSDC(
      nsdcId: json['nsdcId'],
      name: json['name'],
      location: json['location'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
