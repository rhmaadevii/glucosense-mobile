import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

final emailController = TextEditingController();
final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),

          child: Column(
            children: [

              const SizedBox(height: 70),

              // Logo
              Container(
                height: 120,
                width: 120,

                decoration: BoxDecoration(
                  color: const Color(0xff2563EB),
                  borderRadius: BorderRadius.circular(30),
                ),

                child: const Icon(
                  Icons.monitor_heart,
                  color: Colors.white,
                  size: 65,
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                "GlucoSense AI",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Smart Diabetes Prediction",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 50),

TextField(
  controller: emailController,

  decoration: InputDecoration(
    hintText: "Email",
    prefixIcon: const Icon(Icons.email_outlined),

    filled: true,
    fillColor: Colors.white,

    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide.none,
    ),
  ),
),

              const SizedBox(height: 20),

TextField(
  controller: passwordController,
  obscureText: true,

  decoration: InputDecoration(
    hintText: "Password",
    prefixIcon: const Icon(Icons.lock_outline),

    filled: true,
    fillColor: Colors.white,

    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide.none,
    ),
  ),
),

              const SizedBox(height: 12),

              const SizedBox(height: 25),
SizedBox(
                width: double.infinity,
                height: 58,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff2563EB),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),

onPressed: () async {

  try {

await AuthService().login(
  emailController.text.trim(),
  passwordController.text.trim(),
);

    if (!mounted) return;

    Navigator.pushReplacementNamed(
      context,
      "/home",
    );

  } catch (e) {

    ScaffoldMessenger.of(context).showSnackBar(

      SnackBar(
        content: Text(e.toString()),
      ),

    );

  }

},

                  child: const Text(
                    "LOGIN",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [

                  const Text(
                    "Don't have an account?",
                  ),

                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                        context,
                        "/register",
                      );
                    },

                    child: const Text("Register"),
                  )

                ],
              )

            ],
          ),
        ),
      ),
    );
  }
}