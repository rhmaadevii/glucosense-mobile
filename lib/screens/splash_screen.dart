import 'dart:async';

import 'package:flutter/material.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Timer(
      const Duration(seconds: 2),
      () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const LoginScreen(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Container(

        decoration: const BoxDecoration(

          gradient: LinearGradient(

            begin: Alignment.topLeft,
            end: Alignment.bottomRight,

            colors: [
              Color(0xff2563EB),
              Color(0xff3B82F6),
            ],

          ),
        ),

        child: SafeArea(

          child: Center(

            child: Column(

              mainAxisAlignment: MainAxisAlignment.center,

              children: [

                Container(

                  height: 120,
                  width: 120,

                  decoration: BoxDecoration(

                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),

                  ),

                  child: const Icon(

                    Icons.monitor_heart,
                    size: 70,
                    color: Color(0xff2563EB),

                  ),
                ),

                const SizedBox(height: 30),

                const Text(

                  "GlucoSense AI",

                  style: TextStyle(

                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,

                  ),

                ),

                const SizedBox(height: 10),

                const Text(

                  "Smart Diabetes Prediction",

                  style: TextStyle(

                    fontSize: 18,
                    color: Colors.white70,

                  ),

                ),

                const SizedBox(height: 50),

                const CircularProgressIndicator(
                  color: Colors.white,
                ),

                const SizedBox(height: 30),

                const Text(

                  "Powered by Machine Learning",

                  style: TextStyle(

                    color: Colors.white70,

                  ),

                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}