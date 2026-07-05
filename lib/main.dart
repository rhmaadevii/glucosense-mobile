import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/predict_screen.dart';
import 'screens/result_screen.dart';
import 'screens/history_screen.dart';
import 'screens/profile_screen.dart';
import 'widgets/bottom_nav.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const GlucoSenseAI());

}

class GlucoSenseAI extends StatelessWidget {
  const GlucoSenseAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: "GlucoSense AI",

      initialRoute: "/",

    routes: {
      "/": (context) => const SplashScreen(),
      "/login": (context) => const LoginScreen(),
      "/register": (context) => const RegisterScreen(),
      "/home": (context) => const BottomNav(),
      "/predict": (context) => const PredictScreen(),
      "/result": (context) => const ResultScreen(),   
      "/history": (context) => const HistoryScreen(),
      "/profile": (context) => const ProfileScreen(),  
    },
    );
  }
}