import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shadi_flutter_master/view/VendorRegistrationForm/forgotten_password/make_passwork.dart';
import 'package:shadi_flutter_master/widgets/custom_textfield.dart';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../widgets/main_app_button.dart';


class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  @override
  _VerifyOtpScreenState createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final TextEditingController _otpController = TextEditingController();
  String? _errorMessage;

  Future<void> verifyOtp() async {
    final enteredOtp = _otpController.text.trim();

    if (enteredOtp.isEmpty) {
      setState(() {
        _errorMessage = "Please enter the OTP.";
      });
      return;
    }

    // Retrieve the stored OTP from SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    final storedOtp = prefs.getString('stored_otp');

    if (storedOtp == enteredOtp) {
      // OTP is valid
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("OTP verified successfully!"),
        ),
      );
      Get.to(MakePassword());
      // Navigate to the next screen or perform desired action
    } else {
      // OTP is invalid
      setState(() {
        _errorMessage = "Invalid OTP. Please try again.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: const Text(
          "Verify OTP",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Enter the OTP sent to your email address.",
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: 'Enter OTP',
              controller: _otpController,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            if (_errorMessage != null)
              Text(
                _errorMessage!,
                style: const TextStyle(color: Colors.red),
              ),
            const SizedBox(height: 10),
            MainAppButton(
              text: "Verify OTP",
              onPressed: verifyOtp,
            ),
          ],
        ),
      ),
    );
  }
}
