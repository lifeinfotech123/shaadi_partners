import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/view/VendorRegistrationForm/vendor_registration_form.dart';
import 'package:shadi_flutter_master/view/vendor_dashboard/bottom_navigation_bar.dart';
import 'package:shadi_flutter_master/widgets/custom_textfield.dart';
import 'package:shadi_flutter_master/widgets/main_app_button.dart';
import 'package:get/get.dart';

import '../../provider/vendor_registration_provider.dart';


class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final vendorProvider = Provider.of<VendorRegistrationProvider>(context);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: Colors.white,
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Image(
                    image: AssetImage('assets/images/shadi_app_image.png'),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Welcome Back',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black45,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Email Field
                  CustomTextField(
                    controller: _emailController,
                    label: 'Email',
                    prefixIcon: const Icon(Icons.email_outlined),
                  ),
                  const SizedBox(height: 16),

                  // Password Field
                  CustomTextField(
                    controller: _passwordController,
                    label: 'Password',
                    isPassword: true,
                    prefixIcon: const Icon(Icons.lock_outline),
                  ),
                  const SizedBox(height: 8),

                  // Forgot Password
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(color: Colors.black45),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Login Button
                  MainAppButton(
                    text: vendorProvider.isLoading ? 'Logging in...' : 'Login',
                    onPressed: vendorProvider.isLoading
                        ? null
                        : () async {
                      String email = _emailController.text.trim();
                      String password = _passwordController.text.trim();
                      if (email.isEmpty || password.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please fill all fields'),
                          ),
                        );
                        return;
                      }
                      bool success = await vendorProvider.vendorLogin(
                        email: email,
                        password: password,
                      );
                      if (success) {
                        // Navigate to the next screen or dashboard
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Login successful!'),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Login failed. Try again!'),
                          ),
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(onPressed: (){
                    Get.to(VendorBottomNavigationBar());
                  }, child: Text('data')),

                  // Sign Up Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Don't have an account? ",
                        style: TextStyle(color: Colors.black45),
                      ),
                      TextButton(
                        onPressed: () {
                          Get.to(() => VendorRegistrationForm());
                        },
                        child: const Text(
                          'Sign Up',
                          style: TextStyle(
                            color: Colors.black45,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}