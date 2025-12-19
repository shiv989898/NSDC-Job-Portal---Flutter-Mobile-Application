import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/nsdc_provider.dart';
import 'nsdc_dashboard_screen.dart';

class NSDCLoginScreen extends StatefulWidget {
  const NSDCLoginScreen({super.key});

  @override
  State<NSDCLoginScreen> createState() => _NSDCLoginScreenState();
}

class _NSDCLoginScreenState extends State<NSDCLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _otpController = TextEditingController();
  String? _selectedNSDCId;
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _otpSent = false;
  String _generatedOtp = '';
  int _otpResendTimer = 0;

  // Demo credentials for NSDC centers - default credentials for any center
  Map<String, String> get _currentCredentials {
    return {'username': 'admin', 'password': 'admin123'};
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NSDCProvider>().loadNSDCs();
    });
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _sendOtp() {
    if (!_formKey.currentState!.validate()) return;

    // Verify credentials first
    if (!_verifyCredentials()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invalid username or password'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Generate demo OTP
    _generatedOtp = '654321';

    setState(() {
      _otpSent = true;
      _otpResendTimer = 30;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Demo OTP sent: $_generatedOtp'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 5),
      ),
    );

    Future.delayed(const Duration(seconds: 1), _decrementTimer);
  }

  void _decrementTimer() {
    if (_otpResendTimer > 0) {
      setState(() => _otpResendTimer--);
      Future.delayed(const Duration(seconds: 1), _decrementTimer);
    }
  }

  bool _verifyCredentials() {
    if (_selectedNSDCId == null) return false;

    return _usernameController.text.trim() == _currentCredentials['username'] &&
        _passwordController.text.trim() == _currentCredentials['password'];
  }

  bool _verifyOtp() {
    return _otpController.text.trim() == _generatedOtp;
  }

  void _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedNSDCId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select an NSDC center'),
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

    final nsdcProvider = context.read<NSDCProvider>();
    final nsdc = nsdcProvider.getNSDCById(_selectedNSDCId!);

    if (nsdc != null) {
      context.read<AuthProvider>().loginAsNSDC(nsdc);

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const NSDCDashboardScreen(),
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
        title: const Text('NSDC Login'),
      ),
      body: Consumer<NSDCProvider>(
        builder: (context, nsdcProvider, child) {
          if (nsdcProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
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
                        color: Theme.of(context)
                            .colorScheme
                            .primary
                            .withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.business,
                        size: 80,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Title
                  Text(
                    'NSDC Admin Login',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Secure access for training centers',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.grey[600],
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),

                  // NSDC Dropdown
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Select NSDC Center',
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
                    onChanged: _otpSent
                        ? null
                        : (value) {
                            setState(() {
                              _selectedNSDCId = value;
                              _usernameController.clear();
                              _passwordController.clear();
                            });
                          },
                    validator: (value) {
                      if (value == null) return 'Please select an NSDC center';
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Show credentials hint when NSDC is selected
                  if (_selectedNSDCId != null && !_otpSent) ...[
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.blue.shade200),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.info_outline,
                                  color: Colors.blue.shade700, size: 20),
                              const SizedBox(width: 8),
                              Text(
                                'Demo Credentials',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue.shade900,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Username: ${_currentCredentials['username']}',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.blue.shade900,
                              fontFamily: 'monospace',
                            ),
                          ),
                          Text(
                            'Password: ${_currentCredentials['password']}',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.blue.shade900,
                              fontFamily: 'monospace',
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],

                  // Username Field
                  TextFormField(
                    controller: _usernameController,
                    decoration: const InputDecoration(
                      labelText: 'Username',
                      prefixIcon: Icon(Icons.person),
                    ),
                    enabled: !_otpSent && _selectedNSDCId != null,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter username';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Password Field
                  TextFormField(
                    controller: _passwordController,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          setState(() => _obscurePassword = !_obscurePassword);
                        },
                      ),
                    ),
                    obscureText: _obscurePassword,
                    enabled: !_otpSent && _selectedNSDCId != null,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter password';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Send OTP Button
                  if (!_otpSent)
                    ElevatedButton.icon(
                      onPressed: _selectedNSDCId != null ? _sendOtp : null,
                      icon: const Icon(Icons.message),
                      label: const Text('Verify & Send OTP'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),

                  // OTP Field
                  if (_otpSent) ...[
                    Row(
                      children: [
                        const Icon(Icons.check_circle,
                            color: Colors.green, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'Credentials verified successfully',
                          style: TextStyle(
                            color: Colors.green.shade700,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _otpController,
                      decoration: const InputDecoration(
                        labelText: 'Enter OTP',
                        prefixIcon: Icon(Icons.lock_clock),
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
                          onPressed: _otpResendTimer == 0 ? _sendOtp : null,
                          child: Text(
                            _otpResendTimer > 0
                                ? 'Resend in ${_otpResendTimer}s'
                                : 'Resend OTP',
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 24),

                  // Login Button
                  ElevatedButton(
                    onPressed: (_isLoading || !_otpSent) ? null : _handleLogin,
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
                        : const Text(
                            'Login',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                  const SizedBox(height: 20),

                  // Security Info
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.green.shade200),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.security,
                          color: Colors.green.shade700,
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Secure Authentication',
                                style: TextStyle(
                                  color: Colors.green.shade900,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Multi-factor authentication with OTP verification',
                                style: TextStyle(
                                  color: Colors.green.shade800,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
