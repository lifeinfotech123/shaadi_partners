import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:http/http.dart' as http;
import 'package:shadi_flutter_master/view/vendors/vendor_phone_email_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/customer_vendor_email_phone.dart';
import '../view/dashboaard/dashboard.dart';

class AuthProvider with ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  Future<bool> login(String email, String phone) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final url = Uri.parse('https://shaadipartners.com/api/customer-login.php');
    var body = {
      'email': email,
      'phone': phone,
    };
    print(body);
    try {
      final response = await http.post(
        url,
        body: body,
      );

      final data = json.decode(response.body);
      if (data['status'] == 'success') {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString('email', data['email']);
        await prefs.setString('phone', data['phone']);
        Get.to(ShadiDashBoard());
        print(response.body.toString());
        print(response.body.toString());
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        print(response.body.toString());
        _errorMessage = data['message'] ?? 'Login failed';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'An error occurred';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }


  CustomerVendorEmailPhone? _vendors;
  CustomerVendorEmailPhone? get vendors => _vendors;
  Future<void> fetchCustomerVendors() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? email = prefs.getString('email');
    String? phone = prefs.getString('phone');

    if (email == null || phone == null) {
      _errorMessage = 'No saved login details found';
      _isLoading = false;
      notifyListeners();
      return;
    }

    final url = Uri.parse(
        'https://shaadipartners.com/api/get-customer-vendor.php?phone=$phone&email=$email');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final decodedData = json.decode(response.body);
        _vendors = CustomerVendorEmailPhone.fromJson(decodedData);
        _errorMessage = null;
      } else {
        _errorMessage = 'Error: ${response.statusCode} - ${response.reasonPhrase}';
        _vendors = null;
      }
    } catch (e) {
      _errorMessage = 'Exception: $e';
      _vendors = null;
    }

    _isLoading = false;
    notifyListeners();
  }

}