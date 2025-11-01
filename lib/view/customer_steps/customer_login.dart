import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/widgets/custom_textfield.dart';
import 'package:shadi_flutter_master/widgets/main_app_button.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../provider/customer_login_provider.dart';
// import 'auth_provider.dart';

class CustomerLogin extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  CustomerLogin({super.key});

  void _login(BuildContext context) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    String email = emailController.text.trim();
    String phone = phoneController.text.trim();

    if (email.isEmpty || phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter email and phone number')),
      );
      return;
    }

    bool success = await authProvider.login(email, phone);
    if (success) {
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(authProvider.errorMessage ?? 'Login failed')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24.0),
        child: MainAppButton(
          onPressed: () => _login(context),
          text: 'Login',
        ),
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 80),
            const Text(
              'Customer Login',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Welcome back! Please enter your details.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 40),

            CustomTextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress, label: 'Email',
            ),
            const SizedBox(height: 20),

            CustomTextField(
              controller: phoneController,
              keyboardType: TextInputType.number,
              obscureText: true, label: 'Phone',
            ),
            const SizedBox(height: 24),

            // authProvider.isLoading
            //     ? const Center(child: CircularProgressIndicator())
            //     : MainAppButton(
            //   onPressed: () => _login(context),
            //   text: 'Login',
            //
            // ),
          ],
        ),
      ),
    );
  }
}
