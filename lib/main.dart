import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:paat_petti/core/constants/app_routes.dart';
import 'package:paat_petti/core/constants/theme.dart';
import 'package:paat_petti/data/datasource/remote/auth_remote_datasource.dart';
import 'package:paat_petti/data/datasource/remote/jamendo_service.dart';
import 'package:paat_petti/data/repositories/auth_repository_impl.dart';
import 'package:paat_petti/data/repositories/jamendo_service_repository_impl.dart';
import 'package:paat_petti/firebase_options.dart';
import 'package:paat_petti/presentation/auth/bolc/auth_bloc.dart';
import 'package:paat_petti/presentation/auth/screens/reset_password_screen.dart';
import 'package:paat_petti/presentation/auth/screens/signin_screen.dart';
import 'package:paat_petti/presentation/auth/screens/signup_screen.dart';
import 'package:paat_petti/presentation/botton_nav/bloc/bottom_nav_bloc.dart';
import 'package:paat_petti/presentation/botton_nav/screen/bottom_nav_screen.dart';
import 'package:paat_petti/presentation/home/bloc/home_bloc.dart';
import 'package:paat_petti/presentation/player/bloc/player_bloc.dart';
import 'package:paat_petti/presentation/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MainApp());
}

final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              AuthBloc(repository: AuthRepositoryImpl(AuthRemoteDatasource())),
        ),
        BlocProvider(
          create: (context) => HomeBloc(
            repository: JamendoServiceRepositoryImpl(
              songService: JamendoService(),
            ),
          ),
        ),
        BlocProvider(create: (context) => PlayerBloc()),
        BlocProvider(create: (context) => BottomNavBloc()),
      ],
      child: MaterialApp(
        scaffoldMessengerKey: scaffoldMessengerKey,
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
      ),
    );
  }
}
