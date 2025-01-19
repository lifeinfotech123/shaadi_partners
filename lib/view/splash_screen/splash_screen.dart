import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shadi_flutter_master/view/splash_screen/splash_screen_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Initialize the splash screen timer when widget is first created
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SplashScreenProvider>().initializeApp(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/splash_background.jpg'), // Set the background image
            fit: BoxFit.cover, // Cover the entire screen
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/shadi_app_image.png', // Logo or additional content
                width: 200,
                height: 200,
              ),
              // AnimatedSplashText(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}








// class AnimatedSplashText extends StatefulWidget {
//   const AnimatedSplashText({super.key});
//
//   @override
//   State<AnimatedSplashText> createState() => _AnimatedSplashTextState();
// }
//
// class _AnimatedSplashTextState extends State<AnimatedSplashText>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       duration: const Duration(seconds: 2),
//       vsync: this,
//     );
//
//     _fadeAnimation = Tween<double>(
//       begin: 0.0,
//       end: 1.0,
//     ).animate(CurvedAnimation(
//       parent: _controller,
//       curve: Curves.easeInOut,
//     ));
//
//     _slideAnimation = Tween<Offset>(
//       begin: const Offset(0, 0.5),
//       end: Offset.zero,
//     ).animate(CurvedAnimation(
//       parent: _controller,
//       curve: Curves.easeOutCubic,
//     ));
//
//     _controller.forward();
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SlideTransition(
//       position: _slideAnimation,
//       child: FadeTransition(
//         opacity: _fadeAnimation,
//         child: ShaderMask(
//           shaderCallback: (bounds) {
//             return const LinearGradient(
//               colors: [
//                 Colors.white,
//                 Color(0xFF4A00E0),
//               ],
//             ).createShader(bounds);
//           },
//           child: const Text(
//             'SHAADI PARTNERS',
//             style: TextStyle(
//               fontSize: 28,
//               fontWeight: FontWeight.bold,
//               letterSpacing: 2,
//               color: Colors.white,
//               shadows: [
//                 Shadow(
//                   color: Colors.black26,
//                   offset: Offset(2, 2),
//                   blurRadius: 4,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }