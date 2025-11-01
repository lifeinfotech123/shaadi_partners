import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/widgets/custom_textfield.dart';
import 'package:shadi_flutter_master/widgets/main_app_button.dart';
import '../../../provider/forgotten_passwoord{_provider.dart';


class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final forgottenPasswordProvider =
    Provider.of<ForgottenPassword>(context, listen: false);

    final emailController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: const Text("Forgot Password",style: TextStyle(color: Colors.white),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Enter your registered email address to reset your password.",
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress, label: 'Enter Email',

            ),
            const SizedBox(height: 20),
            Consumer<ForgottenPassword>(
              builder: (context, forgottenPassword, _) {
                if (forgottenPassword.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                return MainAppButton(
                  onPressed: () async {
                    final email = emailController.text.trim();
                    if (email.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please enter your email address."),
                        ),
                      );
                      return;
                    }

                    await forgottenPasswordProvider
                        .sendForgotPasswordRequest(email);

                    if (forgottenPasswordProvider.message != null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(forgottenPasswordProvider.message!),
                        ),
                      );
                    }
                  },
                  text: 'Send OTP',

                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
