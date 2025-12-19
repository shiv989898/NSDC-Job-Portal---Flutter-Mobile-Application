# NSDC Job Portal - Flutter Mobile Application

A comprehensive Flutter mobile application that serves both NSDC Training Centers and Job Seekers in a unified platform with role-based authentication and modern UI/UX.

## 📱 About The Project

This is a **single unified application** that provides dual functionality:
- **NSDC Training Center Portal** - For managing students and tracking progress
- **Job Seeker Portal** - For browsing jobs and connecting with training centers

The app uses role selection at startup to provide tailored experiences for different user types.

## ✨ Features

### 🏢 NSDC Training Center Features
- **Secure Authentication** - Username/password with OTP verification (admin/admin123/654321)
- **Student Management** - View and track registered students
- **Student Details** - Comprehensive student information and registration status
- **Real-time Chat** - Direct communication with students
- **Multi-center Support** - Support for multiple NSDC locations

### 👤 Job Seeker Features
- **OTP Authentication** - Secure phone-based registration and login (OTP: 123456)
- **Job Browsing** - Browse available job opportunities
- **Profile Management** - View and manage personal profile
- **NSDC Integration** - View associated NSDC center details
- **Real-time Chat** - Direct communication with NSDC centers
- **Job Application** - Apply for jobs with one tap

### 🎨 UI/UX Features
- **Modern Design** - Beautiful purple gradient theme with Material Design 3
- **Smooth Animations** - Fade-in, slide, and scale animations throughout
- **Responsive Layout** - Optimized for various screen sizes
- **Dark/Light Support** - Adaptive color schemes
- **Intuitive Navigation** - Bottom navigation and smooth page transitions

## 🛠️ Technology Stack

- **Framework:** Flutter 3.38.5
- **Language:** Dart 3.10.4
- **State Management:** Provider (6.1.5)
- **Local Database:** Hive (2.2.3) with flutter_hive integration
- **Authentication:** Custom OTP-based authentication
- **UI Components:** Material Design 3
- **Architecture:** Clean Architecture + MVVM pattern

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.5
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  uuid: ^4.5.2
  intl: ^0.19.0
  path_provider: ^2.1.5

dev_dependencies:
  hive_generator: ^2.0.1
  build_runner: ^2.4.13
```

## 📦 Data Models

### NSDC
```dart
- nsdcId: String (unique identifier)
- name: String (training center name)
- location: String (center location)
- createdAt: DateTime
```

### Student
```dart
- studentId: String (unique identifier)
- fullName: String
- phoneNumber: String (unique, used for login)
- nsdcId: String (links to NSDC)
- registeredAt: DateTime
- isRegistered: bool
```

### Message
```dart
- messageId: String
- from: String (sender ID)
- to: String (recipient ID)
- text: String (message content)
- timestamp: DateTime
- isFromNSDC: bool (identifies sender type)
```

### Job
```dart
- jobId: String
- title: String
- company: String
- location: String
- salaryRange: String (optional)
- description: String
- postedAt: DateTime
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.38.5 or higher)
- Dart SDK (3.10.4 or higher)
- Android Studio / VS Code with Flutter extensions
- Android device or emulator (API 31 or higher)
- Git

### Installation Steps

1. **Clone the repository**
   ```bash
   git clone https://github.com/shiv989898/NSDC-Job-Portal---Flutter-Mobile-Application.git
   cd NSDC-Job-Portal---Flutter-Mobile-Application
   ```

2. **Install Flutter dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate Hive adapters**
   ```bash
   flutter pub run build_runner build
   ```

4. **Connect your Android device or start an emulator**
   ```bash
   flutter devices
   ```

5. **Run the application**
   ```bash
   flutter run
   ```

## 📱 How to Run

### On Android Device

1. Enable USB debugging on your Android device
2. Connect device via USB cable
3. Run:
   ```bash
   flutter run -d <device-id>
   ```

### On Android Emulator

1. Start Android emulator from Android Studio
2. Run:
   ```bash
   flutter run
   ```

### On Windows Desktop (Testing only)

```bash
flutter run -d windows
```

## 🔐 Demo Credentials

### NSDC Admin Login

**For any NSDC center:**
- Username: `admin`
- Password: `admin123`
- OTP: `654321`

**Available NSDC Centers:**
- Digital Learning Hub, Delhi, NCR
- Tech Training Center, Mumbai, Maharashtra
- Innovation Hub, Bangalore, Karnataka
- Skills Academy, Pune, Maharashtra

### Job Seeker Login

**Registration:**
- Enter any 10-digit phone number (e.g., `9876543210`)
- Fill in your full name
- Select an NSDC center
- OTP: `123456`

**Login:**
- Enter registered phone number
- OTP: `123456`

## 📱 How to Use

### For NSDC Users

1. **Launch App**: Open the application with animated role selection
2. **Select Role**: Tap on "NSDC Training Center" card
3. **Login**:
   - Select your NSDC center from dropdown
   - Enter username: `admin`
   - Enter password: `admin123`
   - Tap "Send OTP"
   - Enter OTP: `654321`
   - Tap "Verify & Login"
4. **Dashboard**: View all registered students from your center
5. **Student Details**: Tap on any student to view detailed information
6. **Chat**: Use the "Chat with Student" button to communicate

### For Students/Job Seekers

1. **Launch App**: Open the application
2. **Select Role**: Tap on "Job Seeker" card
3. **Register** (first time):
   - Tap "Register Now"
   - Enter your full name
   - Enter your 10-digit phone number
   - Select your NSDC training center
   - Tap "Send OTP"
   - Enter OTP: `123456`
   - Tap "Verify & Register"
4. **Login** (returning user):
   - Enter your registered phone number
   - Tap "Send OTP"
   - Enter OTP: `123456`
   - Tap "Verify & Login"
5. **Browse Jobs**: View available job listings on the home screen
6. **View Profile**: Access your profile from the bottom navigation
7. **View NSDC Details**: Tap "View NSDC Details" to see your training center info
8. **Chat with NSDC**: Use the "Chat with NSDC" button to communicate

## � Project Structure

```
lib/
├── main.dart                          # Application entry point
├── models/                            # Data models
│   ├── nsdc.dart                      # NSDC model
│   ├── student.dart                   # Student model
│   ├── job.dart                       # Job model
│   ├── message.dart                   # Message model
│   └── *.g.dart                       # Generated Hive adapters
├── providers/                         # State management
│   ├── auth_provider.dart             # Authentication state
│   ├── nsdc_provider.dart             # NSDC data provider
│   ├── student_provider.dart          # Student data provider
│   ├── job_provider.dart              # Job data provider
│   └── chat_provider.dart             # Chat data provider
├── screens/                           # UI screens
│   ├── role_selection_screen.dart     # Initial role selection
│   ├── nsdc/                          # NSDC-specific screens
│   │   ├── nsdc_login_screen.dart
│   │   ├── nsdc_dashboard_screen.dart
│   │   └── student_detail_screen.dart
│   ├── student/                       # Student-specific screens
│   │   ├── student_login_screen.dart
│   │   ├── student_home_screen.dart
│   │   ├── student_profile_screen.dart
│   │   └── nsdc_detail_screen.dart
│   └── chat/                          # Shared chat screen
│       └── chat_screen.dart
├── services/                          # Business logic
│   └── database_service.dart          # Hive database operations
└── utils/                             # Utilities
    ├── app_theme.dart                 # App-wide theme
    └── date_formatter.dart            # Date formatting utilities
```

## 💾 Data Persistence

The app uses **Hive** (NoSQL local database) for data persistence:
- **NSCDs Box** - Stores training center information
- **Students Box** - Stores student registrations and profiles
- **Jobs Box** - Stores job listings
- **Messages Box** - Stores chat messages

### Pre-seeded Data

The app comes with pre-populated demo data:
- 4 NSDC Training Centers (Mumbai, Delhi, Bangalore, Pune)
- 8 Job Listings (Flutter Developer, React Native Developer, etc.)
- Sample data resets on app restart for demo purposes

## 🎯 Key Assumptions & Design Decisions

### 1. **Single App Architecture**
- **Decision:** Built as one unified app instead of two separate apps
- **Rationale:** Better code reuse, easier maintenance, consistent UI/UX
- **Implementation:** Role-based navigation from initial screen

### 2. **Local-First Data Storage**
- **Decision:** Used Hive for local storage instead of backend API
- **Rationale:** Demo purposes, offline-first capability, no server setup needed
- **Trade-off:** Data doesn't sync across devices

### 3. **Demo Authentication**
- **Decision:** Mock OTP system with hardcoded values
- **Rationale:** No SMS gateway integration needed for demo
- **Production Note:** Replace with real OTP service (Twilio, Firebase Auth, etc.)

### 4. **Phone Number as Primary Key**
- **Decision:** Students identified by phone number
- **Rationale:** Simple, unique, practical for India context
- **Validation:** Enforces 10-digit format, uniqueness check

### 5. **Simplified Chat System**
- **Decision:** Basic message storage without real-time updates
- **Rationale:** Demo purposes, no WebSocket/Firebase needed
- **Trade-off:** No push notifications or real-time sync

### 6. **Universal NSDC Credentials**
- **Decision:** All NSDC centers use same credentials
- **Rationale:** Simplified demo experience
- **Production Note:** Implement per-center credential management

### 7. **No Backend Server**
- **Decision:** Pure client-side application
- **Rationale:** Easy to run, no deployment complexity
- **Trade-off:** No cross-device synchronization

## 🔧 Configuration

### App Name & Bundle ID

Update in `android/app/src/main/AndroidManifest.xml`:
```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    package="com.example.nsdc_job_seeker_app">
```

### App Icons

Replace icons in:
- `android/app/src/main/res/mipmap-*/ic_launcher.png`
- `ios/Runner/Assets.xcassets/AppIcon.appiconset/`

## 📊 Testing the Application

### Test Scenario 1: NSDC Tracking Students
1. Login as NSDC (select any training center)
2. Initially, no students will be shown
3. Register a new student (use another device or logout and register)
4. Login back as NSDC
5. Student will now appear in the dashboard

### Test Scenario 2: Student Registration & Job Browsing
1. Select "Job Seeker" role
2. Register with name, phone (10 digits), and select NSDC
3. View job listings on home screen
4. Tap on jobs to see details
5. Navigate to profile to see your NSDC association

### Test Scenario 3: Chat Functionality
1. As NSDC: Open student detail and tap "Chat with Student"
2. Send a message
3. Logout and login as that student
4. Go to Profile > "Chat with NSDC"
5. View the message and reply
6. Switch back to NSDC to see the reply

## 🎥 Demo Video Recording Guide

### Suggested Recording Flow (2-4 minutes)

1. **Introduction** (15 seconds)
   - Show app launch with role selection screen

2. **NSDC Flow** (45 seconds)
   - Login as NSDC
   - Show empty dashboard
   - Explain student tracking feature

3. **Student Registration** (30 seconds)
   - Logout and register as a student
   - Show registration form
   - Select NSDC from dropdown

4. **Job Browsing** (30 seconds)
   - Browse job listings
   - Open job details modal
   - Show apply functionality

5. **Profile & NSDC Details** (30 seconds)
   - Navigate to profile tab
   - Show NSDC association
   - Open NSDC details screen

6. **NSDC Dashboard Updated** (30 seconds)
   - Logout and login back as NSDC
   - Show student now appears in dashboard
   - Open student detail

7. **Chat Demonstration** (45 seconds)
   - As NSDC: Send message to student
   - As Student: View and reply to message
   - Show conversation persistence

## 🔍 Technical Highlights

### Optimization
- Efficient state management with Provider
- Lazy loading of data
- Optimized list rendering with ListView.builder
- Minimal rebuilds using Consumer widgets

### Code Quality
- Clean architecture with separation of concerns
- Repository pattern for data access
- Reusable UI components
- Comprehensive error handling

### User Experience
- Smooth animations and transitions
- Responsive design
- Clear visual feedback
- Intuitive navigation

## 🐛 Troubleshooting

### Issue: Build fails with "Gradle error"
**Solution:** Clean and rebuild
```bash
flutter clean
flutter pub get
flutter run
```

### Issue: "No devices found"
**Solution:** 
- Check USB debugging is enabled
- Try `adb devices` to verify connection
- Restart ADB: `adb kill-server && adb start-server`

### Issue: Hot reload not working
**Solution:** 
- Press `R` for hot restart instead of `r`
- Or restart the app completely

### Issue: Hive adapters not found
**Solution:** 
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## 📝 Development Notes

### Running Tests
```bash
flutter test
```

### Building APK
```bash
flutter build apk --release
```

### Building App Bundle (for Play Store)
```bash
flutter build appbundle --release
```

## 🌟 Features Roadmap

- [ ] Backend API integration
- [ ] Real-time chat with Firebase
- [ ] Push notifications
- [ ] Job application tracking
- [ ] Resume upload functionality
- [ ] Admin dashboard for analytics
- [ ] Multi-language support
- [ ] Dark mode toggle

## � License

This project is created for educational/demonstration purposes.

## 👥 Author

**Shiv Goyal**  
📧 shivgoyal9988@gmail.com  
🔗 GitHub: [@shiv989898](https://github.com/shiv989898)

## 🙏 Acknowledgments

- Flutter team for the comprehensive framework
- Material Design 3 for modern UI guidelines
- Open source community for amazing packages

---

**Note:** This is a demonstration application. For production use, implement:
- Real backend API
- Secure authentication system
- Data encryption
- Proper error handling
- Unit and integration tests
- API key management
- Production-grade security measures
