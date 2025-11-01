import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/provider/customer_login_provider.dart';
import 'package:shadi_flutter_master/provider/forgotten_passwoord%7B_provider.dart';
import 'package:shadi_flutter_master/provider/payment_provider.dart';
import 'package:shadi_flutter_master/provider/vendor_registration_provider.dart';

import 'package:shadi_flutter_master/view/splash_screen/splash_screen.dart';
import 'package:shadi_flutter_master/view/splash_screen/splash_screen_provider.dart';

import 'firebase_options.dart';
void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (context) => VendorRegistrationProvider()),
      
      ChangeNotifierProvider(create: (context) => SplashScreenProvider()),
      ChangeNotifierProvider(create: (context) => ForgottenPassword()),
     ChangeNotifierProvider(create: (context) => AuthProvider()),
     ChangeNotifierProvider(create: (context) => PaymentProvider()),
    ],
    child: GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    ),
    );
  }
}


