import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/student_provider.dart';
import '../../providers/nsdc_provider.dart';
import 'student_home_screen.dart';

class StudentLoginScreen extends StatefulWidget {
  const StudentLoginScreen({super.key});

  @override
  State<StudentLoginScreen> createState() => _StudentLoginScreenState();
}

class _StudentLoginScreenState extends State<StudentLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();
  String? _selectedNSDCId;
  bool _isLoading = false;
  bool _isLoginMode = false;
  bool _otpSent = false;
  String _generatedOtp = '';
  int _otpResendTimer = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NSDCProvider>().loadNSDCs();
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _sendOtp() {
    if (_phoneController.text.trim().length != 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid 10-digit phone number'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Generate demo OTP (in real app, this would be sent via SMS)
    _generatedOtp = '123456';
    
    setState(() {
      _otpSent = true;
      _otpResendTimer = 30;
    });

    // Show OTP in demo (remove in production)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Demo OTP sent: $_generatedOtp'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 5),
      ),
    );

    // Start countdown timer
    Future.delayed(const Duration(seconds: 1), _decrementTimer);
  }

  void _decrementTimer() {
    if (_otpResendTimer > 0) {
      setState(() => _otpResendTimer--);
      Future.delayed(const Duration(seconds: 1), _decrementTimer);
    }
  }

  bool _verifyOtp() {
    return _otpController.text.trim() == _generatedOtp;
  }

  void _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedNSDCId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select an NSDC'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Verify OTP
    if (!_verifyOtp()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invalid OTP. Please try again.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    final studentProvider = context.read<StudentProvider>();
    final success = await studentProvider.registerStudent(
      fullName: _nameController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
      nsdcId: _selectedNSDCId!,
    );

    if (success) {
      final student = studentProvider.getStudentByPhone(_phoneController.text.trim());
      if (student != null && mounted) {
        context.read<AuthProvider>().loginAsStudent(student);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const StudentHomeScreen()),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(studentProvider.error ?? 'Registration failed'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }

    setState(() => _isLoading = false);
  }

  void _handleLogin() async {
    if (_phoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your phone number'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Verify OTP
    if (!_verifyOtp()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invalid OTP. Please try again.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    final studentProvider = context.read<StudentProvider>();
    final student = studentProvider.loginStudent(_phoneController.text.trim());

    if (student != null) {
      context.read<AuthProvider>().loginAsStudent(student);
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const StudentHomeScreen()),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Phone number not registered. Please register first.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isLoginMode ? 'Login' : 'Register'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              
              // Header Icon
              Center(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.person,
                    size: 80,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // Title
              Text(
                _isLoginMode ? 'Welcome Back!' : 'Create Account',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                _isLoginMode
                    ? 'Login to find your dream job'
                    : 'Register to explore job opportunities',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              // Name Field (only for registration)
              if (!_isLoginMode) ...[
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
              ],

              // Phone Field
              TextFormField(
                controller: _phoneController,
                decoration: InputDecoration(
                  labelText: 'Phone Number',
                  prefixIcon: const Icon(Icons.phone),
                  suffixIcon: _otpSent
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : null,
                ),
                keyboardType: TextInputType.phone,
                enabled: !_otpSent,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter phone number';
                  }
                  if (value.length != 10) {
                    return 'Phone number must be 10 digits';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Send OTP Button
              if (!_otpSent)
                ElevatedButton.icon(
                  onPressed: _sendOtp,
                  icon: const Icon(Icons.message),
                  label: const Text('Send OTP'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),

              // OTP Field
              if (_otpSent) ...[
                TextFormField(
                  controller: _otpController,
                  decoration: const InputDecoration(
                    labelText: 'Enter OTP',
                    prefixIcon: Icon(Icons.lock),
                    hintText: '6-digit OTP',
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter OTP';
                    }
                    if (value.length != 6) {
                      return 'OTP must be 6 digits';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Demo OTP: $_generatedOtp',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    TextButton(
                      onPressed: _otpResendTimer == 0
                          ? () {
                              _sendOtp();
                            }
                          : null,
                      child: Text(
                        _otpResendTimer > 0
                            ? 'Resend in ${_otpResendTimer}s'
                            : 'Resend OTP',
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 16),

              // NSDC Dropdown (only for registration)
              if (!_isLoginMode)
                Consumer<NSDCProvider>(
                  builder: (context, nsdcProvider, child) {
                    if (nsdcProvider.isLoading) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(16.0),
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }

                    return DropdownButtonFormField<String>(
                      decoration: const InputDecoration(
                        labelText: 'Select NSDC',
                        prefixIcon: Icon(Icons.business),
                      ),
                      value: _selectedNSDCId,
                      items: nsdcProvider.nsdcs.map((nsdc) {
                        return DropdownMenuItem(
                          value: nsdc.nsdcId,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(nsdc.name),
                              Text(
                                nsdc.location,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() => _selectedNSDCId = value);
                      },
                      validator: (value) {
                        if (value == null) {
                          return 'Please select an NSDC';
                        }
                        return null;
                      },
                    );
                  },
                ),
              const SizedBox(height: 32),

              // Submit Button
              ElevatedButton(
                onPressed: (_isLoading || !_otpSent)
                    ? null
                    : (_isLoginMode ? _handleLogin : _handleRegister),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        _isLoginMode ? 'Login' : 'Register',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
              const SizedBox(height: 16),

              // Toggle Login/Register
              TextButton(
                onPressed: () {
                  setState(() {
                    _isLoginMode = !_isLoginMode;
                    _otpSent = false;
                    _otpController.clear();
                    _otpResendTimer = 0;
                    _formKey.currentState?.reset();
                  });
                },
                child: Text(
                  _isLoginMode
                      ? 'Don\'t have an account? Register'
                      : 'Already have an account? Login',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
