import 'package:hive/hive.dart';

part 'job.g.dart';

@HiveType(typeId: 3)
class Job extends HiveObject {
  @HiveField(0)
  String jobId;

  @HiveField(1)
  String title;

  @HiveField(2)
  String company;

  @HiveField(3)
  String location;

  @HiveField(4)
  String? salaryRange;

  @HiveField(5)
  String description;

  @HiveField(6)
  DateTime postedAt;

  Job({
    required this.jobId,
    required this.title,
    required this.company,
    required this.location,
    this.salaryRange,
    required this.description,
    DateTime? postedAt,
  }) : postedAt = postedAt ?? DateTime.now();

  Map<String, dynamic> toJson() {
    return {
      'jobId': jobId,
      'title': title,
      'company': company,
      'location': location,
      'salaryRange': salaryRange,
      'description': description,
      'postedAt': postedAt.toIso8601String(),
    };
  }

  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      jobId: json['jobId'],
      title: json['title'],
      company: json['company'],
      location: json['location'],
      salaryRange: json['salaryRange'],
      description: json['description'],
      postedAt: DateTime.parse(json['postedAt']),
    );
  }
}
