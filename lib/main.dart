import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'models/nsdc.dart';
import 'models/student.dart';
import 'models/message.dart';
import 'models/job.dart';
import 'providers/auth_provider.dart';
import 'providers/nsdc_provider.dart';
import 'providers/student_provider.dart';
import 'providers/chat_provider.dart';
import 'providers/job_provider.dart';
import 'services/database_service.dart';
import 'screens/role_selection_screen.dart';
import 'utils/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive
  await Hive.initFlutter();
  
  // Register Hive Adapters
  Hive.registerAdapter(NSDCAdapter());
  Hive.registerAdapter(StudentAdapter());
  Hive.registerAdapter(MessageAdapter());
  Hive.registerAdapter(JobAdapter());
  
  // Initialize Database
  await DatabaseService.instance.initialize();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => NSDCProvider()),
        ChangeNotifierProvider(create: (_) => StudentProvider()),
        ChangeNotifierProvider(create: (_) => ChatProvider()),
        ChangeNotifierProvider(create: (_) => JobProvider()),
      ],
      child: MaterialApp(
        title: 'NSDC Job Seeker App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const RoleSelectionScreen(),
      ),
    );
  }
}
