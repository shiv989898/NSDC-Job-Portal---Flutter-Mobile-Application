import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../models/nsdc.dart';
import '../models/student.dart';
import '../models/message.dart';
import '../models/job.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._internal();
  factory DatabaseService() => instance;
  DatabaseService._internal();

  static const String nsdcBoxName = 'nsdc_box';
  static const String studentBoxName = 'student_box';
  static const String messageBoxName = 'message_box';
  static const String jobBoxName = 'job_box';

  late Box<NSDC> nsdcBox;
  late Box<Student> studentBox;
  late Box<Message> messageBox;
  late Box<Job> jobBox;

  final uuid = const Uuid();

  Future<void> initialize() async {
    nsdcBox = await Hive.openBox<NSDC>(nsdcBoxName);
    studentBox = await Hive.openBox<Student>(studentBoxName);
    messageBox = await Hive.openBox<Message>(messageBoxName);
    jobBox = await Hive.openBox<Job>(jobBoxName);

    // Seed initial data if boxes are empty
    await _seedInitialData();
  }

  Future<void> _seedInitialData() async {
    // Seed NSDCs if empty
    if (nsdcBox.isEmpty) {
      final nsdcs = [
        NSDC(
          nsdcId: 'nsdc_001',
          name: 'Tech Skills Training Center',
          location: 'Mumbai, Maharashtra',
        ),
        NSDC(
          nsdcId: 'nsdc_002',
          name: 'Digital Learning Hub',
          location: 'Delhi, NCR',
        ),
        NSDC(
          nsdcId: 'nsdc_003',
          name: 'Professional Development Institute',
          location: 'Bangalore, Karnataka',
        ),
        NSDC(
          nsdcId: 'nsdc_004',
          name: 'Skill Enhancement Academy',
          location: 'Pune, Maharashtra',
        ),
      ];

      for (var nsdc in nsdcs) {
        await nsdcBox.put(nsdc.nsdcId, nsdc);
      }
    }

    // Seed Jobs if empty
    if (jobBox.isEmpty) {
      final jobs = [
        Job(
          jobId: 'job_001',
          title: 'Flutter Developer',
          company: 'Tech Innovations Pvt Ltd',
          location: 'Mumbai, Maharashtra',
          salaryRange: '₹6,00,000 - ₹10,00,000/year',
          description: 'Looking for an experienced Flutter developer to join our mobile development team.',
        ),
        Job(
          jobId: 'job_002',
          title: 'React Native Developer',
          company: 'Digital Solutions Inc',
          location: 'Bangalore, Karnataka',
          salaryRange: '₹7,00,000 - ₹12,00,000/year',
          description: 'Seeking a skilled React Native developer for building cross-platform mobile applications.',
        ),
        Job(
          jobId: 'job_003',
          title: 'Frontend Developer',
          company: 'Web Masters Co',
          location: 'Delhi, NCR',
          salaryRange: '₹5,00,000 - ₹9,00,000/year',
          description: 'Join our frontend team to create beautiful and responsive web applications.',
        ),
        Job(
          jobId: 'job_004',
          title: 'Mobile App Developer',
          company: 'App Builders India',
          location: 'Pune, Maharashtra',
          salaryRange: '₹6,50,000 - ₹11,00,000/year',
          description: 'Develop innovative mobile applications using latest technologies.',
        ),
        Job(
          jobId: 'job_005',
          title: 'Full Stack Developer',
          company: 'Innovation Labs',
          location: 'Hyderabad, Telangana',
          salaryRange: '₹8,00,000 - ₹15,00,000/year',
          description: 'Work on end-to-end development of web and mobile applications.',
        ),
        Job(
          jobId: 'job_006',
          title: 'UI/UX Designer',
          company: 'Design Studio Pro',
          location: 'Mumbai, Maharashtra',
          salaryRange: '₹5,50,000 - ₹9,50,000/year',
          description: 'Create intuitive and engaging user interfaces for mobile and web applications.',
        ),
        Job(
          jobId: 'job_007',
          title: 'Android Developer',
          company: 'Mobile First Solutions',
          location: 'Bangalore, Karnataka',
          salaryRange: '₹6,00,000 - ₹11,00,000/year',
          description: 'Develop native Android applications with modern architecture patterns.',
        ),
        Job(
          jobId: 'job_008',
          title: 'iOS Developer',
          company: 'Apple Tech Services',
          location: 'Delhi, NCR',
          salaryRange: '₹7,00,000 - ₹13,00,000/year',
          description: 'Build and maintain iOS applications using Swift and modern frameworks.',
        ),
      ];

      for (var job in jobs) {
        await jobBox.put(job.jobId, job);
      }
    }
  }

  // NSDC Operations
  Future<void> addNSDC(NSDC nsdc) async {
    await nsdcBox.put(nsdc.nsdcId, nsdc);
  }

  NSDC? getNSDCById(String nsdcId) {
    return nsdcBox.get(nsdcId);
  }

  List<NSDC> getAllNSDCs() {
    return nsdcBox.values.toList();
  }

  // Student Operations
  Future<String> addStudent(Student student) async {
    await studentBox.put(student.phoneNumber, student);
    return student.studentId;
  }

  Student? getStudentByPhone(String phoneNumber) {
    return studentBox.get(phoneNumber);
  }

  List<Student> getStudentsByNSDC(String nsdcId) {
    return studentBox.values.where((s) => s.nsdcId == nsdcId).toList();
  }

  List<Student> getAllStudents() {
    return studentBox.values.toList();
  }

  bool isPhoneRegistered(String phoneNumber) {
    return studentBox.containsKey(phoneNumber);
  }

  // Message Operations
  Future<void> addMessage(Message message) async {
    await messageBox.put(message.messageId, message);
  }

  List<Message> getMessagesBetween(String userId1, String userId2) {
    return messageBox.values.where((msg) {
      return (msg.from == userId1 && msg.to == userId2) ||
          (msg.from == userId2 && msg.to == userId1);
    }).toList()
      ..sort((a, b) => a.timestamp.compareTo(b.timestamp));
  }

  List<Message> getAllMessages() {
    return messageBox.values.toList();
  }

  // Job Operations
  Future<void> addJob(Job job) async {
    await jobBox.put(job.jobId, job);
  }

  List<Job> getAllJobs() {
    return jobBox.values.toList()
      ..sort((a, b) => b.postedAt.compareTo(a.postedAt));
  }

  Job? getJobById(String jobId) {
    return jobBox.get(jobId);
  }

  // Clear all data (for testing)
  Future<void> clearAllData() async {
    await nsdcBox.clear();
    await studentBox.clear();
    await messageBox.clear();
    await jobBox.clear();
    await _seedInitialData();
  }
}
