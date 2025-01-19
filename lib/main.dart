import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/provider/vendor_registration_provider.dart';
import 'package:shadi_flutter_master/view/splash_screen/splash_screen.dart';
import 'package:shadi_flutter_master/view/splash_screen/splash_screen_provider.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (context) => VendorRegistrationProvider()),
      ChangeNotifierProvider(create: (context) => SplashScreenProvider()),
    ],
    child: GetMaterialApp(

      home: SplashScreen(),
    ),
    );
  }
}


