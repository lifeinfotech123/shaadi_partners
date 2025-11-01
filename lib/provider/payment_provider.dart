import 'dart:convert';

import 'package:cool_alert/cool_alert.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:http/http.dart'as http;
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:shadi_flutter_master/model/payment_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/get_data_by_vendorID.dart';
import '../model/stepper_plan_model.dart';
import '../view/vendor_dashboard/bottom_navigation_bar.dart';


class PaymentProvider with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  StepperPlanModel? _stepperPlanModel;
  StepperPlanModel? get stepperPlanModel => _stepperPlanModel;

  PaymentModel? _paymentModel;
  PaymentModel? get paymentModel => _paymentModel;

  String? _pendingPlanId;
  BuildContext? _pendingContext;

  late Razorpay _razorpay;

  PaymentProvider() {
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  Future<String?> getVendorID() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('vendorID');
  }

  Future<void> fetchVendorPlanStepFour() async {
    _isLoading = true;
    notifyListeners();

    try {
      var response = await http.get(Uri.parse('https://shaadipartners.com/api/get-plan.php'));
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        _stepperPlanModel = StepperPlanModel.fromJson(jsonData);
      }
    } catch (_) {} finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> selectYourPlan(BuildContext context, String planId) async {
    final prefs = await SharedPreferences.getInstance();
    String? vendorId = prefs.getString('vendorID');

    var body = {
      "vendor_id": vendorId,
      "plan_id": planId,
    };

    var response = await http.post(
      Uri.parse('https://shaadipartners.com/api/vender-register-step-4.php'),
      body: body,
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      CoolAlert.show(
        context: context,
        type: CoolAlertType.success,
        title: "Success",
        text: "Plan upgraded successfully!",
        confirmBtnText: "Done",
        backgroundColor: Colors.green.shade100,
        onConfirmBtnTap: () {
          Get.off(VendorBottomNavigationBar());
        },
      );
      return true;
    } else {
      print("Plan upgrade failed: ${response.body}");
      return false;
    }
  }

  Future<void> fetchPaymentDetails() async {
    isLoading = true;
    var response = await http.get(Uri.parse("https://shaadipartners.com/api/get-payment-details.php"));
    if (response.statusCode == 200) {
      _paymentModel = PaymentModel.fromJson(json.decode(response.body));
    }
    isLoading = false;
  }

  Map<String, String> userFields(GetDataByVendorID? vendorData) {
    if (vendorData?.data == null) return {'phone': '', 'email': ''};

    return {
      'phone': vendorData?.data?.number ?? '',
      'email': vendorData?.data?.email ?? '',
    };
  }

  Future<void> openCheckout({
    required BuildContext context,
    required String planId,
    required String price,
    required String phone,
    required String email,
  }) async {
    await fetchPaymentDetails();

    var amountInPaise = (double.tryParse(price) ?? 1) * 100;

    var options = {
      'key': _paymentModel?.data?.key ?? '',
      'amount': amountInPaise.toInt(),
      'name': 'Shaadi Partners',
      'description': 'Plan Purchase',
      'prefill': {
        'contact': phone,
        'email': email,
      },
      'external': {
        'wallets': ['paytm']
      }
    };

    try {
      _razorpay.open(options);
      _pendingPlanId = planId;
      _pendingContext = context;
    } catch (e) {
      debugPrint('Error opening checkout: $e');
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) async {
    if (_pendingPlanId != null && _pendingContext != null) {
      bool success = await selectYourPlan(_pendingContext!, _pendingPlanId!);

      if (success) {
        final prefs = await SharedPreferences.getInstance();
        final selectedPlan = _stepperPlanModel?.data?.firstWhere(
              (p) => p.pid.toString() == _pendingPlanId,
          // orElse: () => null,
        );

        if (selectedPlan != null) {
          final expiryDate = DateTime.now().add(
            Duration(days: int.tryParse(selectedPlan.planDuration ?? '1')! * 30),
          );
          await prefs.setString('activePlanId', selectedPlan.pid.toString());
          await prefs.setString('planExpiry', expiryDate.toIso8601String());
        }

        notifyListeners();
      }

      _pendingPlanId = null;
      _pendingContext = null;
    }
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    print("Payment failed: ${response.code} - ${response.message}");
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    print("External wallet selected: ${response.walletName}");
  }

  Future<String?> getActivePlanId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('activePlanId');
  }

  Future<DateTime?> getPlanExpiry() async {
    final prefs = await SharedPreferences.getInstance();
    final expiryString = prefs.getString('planExpiry');
    if (expiryString != null) {
      return DateTime.tryParse(expiryString);
    }
    return null;
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }
}

