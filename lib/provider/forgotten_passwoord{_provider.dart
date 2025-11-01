import 'package:flutter/cupertino.dart';

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shadi_flutter_master/view/VendorRegistrationForm/forgotten_password/verifyOtp.dart';
import 'package:shadi_flutter_master/view/VendorRegistrationForm/log_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
//
// class ForgottenPassword with ChangeNotifier {
//   bool _isLoading = false;
//   String? _message;
//   String? _otp;
//
//   bool get isLoading => _isLoading;
//   String? get message => _message;
//   String? get otp => _otp;
//
//   Future<void> sendForgotPasswordRequest(String email) async {
//     const url = "https://shaadipartners.com/api/forget-password.php";
//
//     _isLoading = true;
//     notifyListeners();
//
//     try {
//       final response = await http.post(
//         Uri.parse(url),
//         body: {"email": email},
//       );
//
//       final data = json.decode(response.body);
//
//       if (data['status'] == "success") {
//         print(response.body.toString());
//         _message = data['message'];
//         _otp = data['otp'].toString();
//        var  vndorId = data['vendor_id'].toString();
//
//         // Save OTP to SharedPreferences
//         final prefs = await SharedPreferences.getInstance();
//         await prefs.setString('stored_otp', _otp!);
//         await prefs.setString('vendorIdd', vndorId!);
//         Get.to(VerifyOtpScreen());
//       } else {
//         _message = data['message'] ?? "Something went wrong.";
//       }
//     } catch (error) {
//       _message = "Failed to connect to server.";
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }
//
//   Future<void> updatePassword(String password) async {
//     final prefs = await SharedPreferences.getInstance();
//     String? vendorId = prefs.getString('vendorIdd');
//
//     if (vendorId == null) {
//       _message = "Vendor ID not found.";
//       notifyListeners();
//       return;
//     }
//
//     const url = "https://shaadipartners.com/api/new-password.php";
//
//     _isLoading = true;
//     notifyListeners();
//
//     try {
//       final body = {
//         "password": password,
//         "vendor_id": vendorId,
//       };
//
//       print("frootten body"+body.toString());
//
//       final response = await http.post(
//         Uri.parse(url),
//         body: body,
//       );
//
//       final data = json.decode(response.body);
//
//       if (data['status'] == "success") {
//         _message = data['message'];
//         Get.offAll(LoginScreen()); // Clears navigation stack
//       } else {
//         _message = data['message'] ?? "Something went wrong.";
//       }
//     } catch (error) {
//       _message = "Failed to connect to server.";
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }
//
//
// }


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
// import '../screens/login_screen.dart';

class ForgottenPassword with ChangeNotifier {
  bool _isLoading = false;
  String? _message;
  String? _otp;

  bool get isLoading => _isLoading;
  String? get message => _message;
  String? get otp => _otp;

  Future<void> sendForgotPasswordRequest(String email) async {
    const url = "https://shaadipartners.com/api/forget-password.php";

    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse(url),
        body: {"email": email},
      );

      final data = json.decode(response.body);

      if (data['status'] == "success") {
        _message = data['message'];
        _otp = data['otp'].toString();
        String vendorId = data['vendor_id'].toString();

        // Save to SharedPreferences
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('stored_otp', _otp!);
        await prefs.setString('vendorIdd', vendorId);

        Get.to(() => VerifyOtpScreen());
      } else {
        _message = data['message'] ?? "Something went wrong.";
      }
    } catch (error) {
      _message = "Failed to connect to server.";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  Future<void> updatePassword(String password) async {
    final prefs = await SharedPreferences.getInstance();
    String? vendorId = prefs.getString('vendorIdd');

    if (vendorId == null) {
      _message = "Vendor ID not found.";
      notifyListeners();
      return;
    }

    const url = "https://shaadipartners.com/api/new-password.php";

    _isLoading = true;
    notifyListeners();

    try {
      final body = {
        "password": password,
        "vendor_id": vendorId,
      };

      print("frootten body" + body.toString());

      final response = await http.post(
        Uri.parse(url),
        body: body,
      );

      final data = json.decode(response.body);

      if (data['status'] == "success") {
        _message = data['message'];
        Get.offAll(LoginScreen()); // Clears navigation stack and navigates to LoginScreen
      } else {
        _message = data['message'] ?? "Something went wrong.";
      }
    } catch (error) {
      _message = "Failed to connect to server.";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
