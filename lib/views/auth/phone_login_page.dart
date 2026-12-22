
import 'package:flutter/material.dart';
import 'package:recarepointowner/main/main_page.dart';
import 'package:recarepointowner/services/phone_services.dart';


class PhoneLoginPage extends StatefulWidget {
  const PhoneLoginPage({super.key});

  @override
  State<PhoneLoginPage> createState() => _PhoneLoginPageState();
}

class _PhoneLoginPageState extends State<PhoneLoginPage> {
  final phoneController = TextEditingController();
  final otpController = TextEditingController();

  final PhoneAuthService _phoneAuthService = PhoneAuthService();

  String? verificationId;
  bool otpSent = false;
  bool isLoading = false;

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> sendOTP() async {
    final phone = phoneController.text.trim();

    if (phone.length != 10) {
      showMessage('Enter a valid 10-digit phone number');
      return;
    }

    setState(() => isLoading = true);

    try {
      await _phoneAuthService.sendOTP(
        phoneNumber: '+91$phone',
        onCodeSent: (id) {
          if (!mounted) return;

          setState(() {
            verificationId = id;
            otpSent = true;
            isLoading = false;
          });

          showMessage('OTP sent successfully');
        },
        onError: (error) {
          if (!mounted) return;
          setState(() => isLoading = false);
          showMessage(error);
        },
        onVerificationCompleted: (credential) async {
          try {
            await _phoneAuthService.verifyOTP(
              verificationId: credential.verificationId!,
              smsCode: credential.smsCode!,
            );
            navigateToHome();
          } catch (e) {
            if (!mounted) return;
            setState(() => isLoading = false);
            showMessage('Automatic verification failed');
          }
        },
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => isLoading = false);
      showMessage('Something went wrong: $e');
    }
  }

  Future<void> verifyOTP() async {
    if (verificationId == null ||
        otpController.text.trim().length != 6) {
      showMessage('Enter valid OTP');
      return;
    }

    setState(() => isLoading = true);

    try {
      await _phoneAuthService.verifyOTP(
        verificationId: verificationId!,
        smsCode: otpController.text.trim(),
      );

      navigateToHome();
    } catch (e) {
      if (!mounted) return;
      setState(() => isLoading = false);
      showMessage('Invalid OTP');
    }
  }

  void navigateToHome() {
    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const MainPage(),
      ),
      (route) => false,
    );
  }

  @override
  void dispose() {
    phoneController.dispose();
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Phone Login'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              maxLength: 10,
              decoration: const InputDecoration(
                labelText: 'Phone Number',
                prefixText: '+91 ',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            if (otpSent)
              TextField(
                controller: otpController,
                keyboardType: TextInputType.number,
                maxLength: 6,
                decoration: const InputDecoration(
                  labelText: 'Enter OTP',
                  border: OutlineInputBorder(),
                ),
              ),

            const SizedBox(height: 20),

            GestureDetector(
              onTap: isLoading
                  ? null
                  : otpSent
                      ? verifyOTP
                      : sendOTP,
              child: Container(
                width: double.infinity,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFFB3262D),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: isLoading
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : Text(
                          otpSent ? 'Verify OTP' : 'Send OTP',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
