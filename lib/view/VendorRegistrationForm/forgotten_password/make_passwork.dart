import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/view/VendorRegistrationForm/log_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../provider/forgotten_passwoord{_provider.dart';
import '../../../widgets/custom_textfield.dart';
import '../../../widgets/main_app_button.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';


class MakePassword extends StatefulWidget {
  const MakePassword({super.key});

  @override
  _MakePasswordState createState() => _MakePasswordState();
}

class _MakePasswordState extends State<MakePassword> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  String? _errorMessage;

  Future<void> updatePassword() async {
    final password = _passwordController.text.trim();
    final confirmPassword = _confirmPasswordController.text.trim();

    // Validate that both password fields are filled
    if (password.isEmpty || confirmPassword.isEmpty) {
      setState(() {
        _errorMessage = "Please fill in both password fields.";
      });
      return;
    }

    // Validate that both passwords match
    if (password != confirmPassword) {
      setState(() {
        _errorMessage = "Passwords do not match.";
      });
      return;
    }

    // Retrieve vendor ID from SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    var vendor_id = prefs.get('vendorID');

    if (vendor_id == null) {
      setState(() {
        _errorMessage = "Vendor ID not found. Please try again.";
      });
      return;
    }

    // Call API to update the password
    final forgottenPasswordProvider =
    Provider.of<ForgottenPassword>(context, listen: false);

    await forgottenPasswordProvider.updatePassword(password);

    if (forgottenPasswordProvider.message != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(forgottenPasswordProvider.message!),
        ),
      );

      if (forgottenPasswordProvider.message == "Updated Successfully") {
        // Navigate to login or desired screen after success
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: const Text(
          "Set New Password",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Enter your new password.",
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: 'New Password',
              controller: _passwordController,
              obscureText: true,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: 'Confirm Password',
              controller: _confirmPasswordController,
              obscureText: true,
            ),
            const SizedBox(height: 20),
            if (_errorMessage != null)
              Text(
                _errorMessage!,
                style: const TextStyle(color: Colors.red),
                textAlign: TextAlign.center,
              ),
            const SizedBox(height: 10),
            Consumer<ForgottenPassword>(
              builder: (context, forgottenPassword, _) {
                if (forgottenPassword.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                return MainAppButton(
                  text: "Update Password",
                  onPressed: updatePassword,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}