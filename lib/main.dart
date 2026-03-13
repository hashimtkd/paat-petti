import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:paat_petti/core/constants/app_routes.dart';
import 'package:paat_petti/core/constants/theme.dart';
import 'package:paat_petti/firebase_options.dart';

import 'package:paat_petti/presentation/auth/screens/reset_password_screen.dart';
import 'package:paat_petti/presentation/auth/screens/signin_screen.dart';
import 'package:paat_petti/presentation/auth/screens/signup_screen.dart';
import 'package:paat_petti/presentation/botton_nav/screen/bottom_nav_screen.dart';
import 'package:paat_petti/presentation/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (context) => const SplashScreen(),
        AppRoutes.signin: (context) => SigninScreen(),
        AppRoutes.signup: (context) => SignupScreen(),
        AppRoutes.forgotPassword: (context) => ResetPasswordScreen(),
        AppRoutes.bottomNav: (context) => const BottomNavScreen(),
      },
    );
  }
}
