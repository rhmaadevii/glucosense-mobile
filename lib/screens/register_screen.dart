import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28),

        child: Column(

          children: [

            const SizedBox(height: 10),

            Container(
              height: 90,
              width: 90,

              decoration: BoxDecoration(
                color: const Color(0xff2563EB),
                borderRadius: BorderRadius.circular(25),
              ),

              child: const Icon(
                Icons.person_add_alt_1,
                color: Colors.white,
                size: 45,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Create Account",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Register to continue",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 35),

            TextField(
              controller: nameController,

              decoration: InputDecoration(
                hintText: "Full Name",
                prefixIcon: const Icon(Icons.person_outline),

                filled: true,
                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 18),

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

            const SizedBox(height: 18),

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

            const SizedBox(height: 18),

            TextField(
              controller: confirmPasswordController,
              obscureText: true,

              decoration: InputDecoration(
                hintText: "Confirm Password",
                prefixIcon: const Icon(Icons.lock_outline),

                filled: true,
                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 35),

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

                  if(passwordController.text != confirmPasswordController.text){

                    ScaffoldMessenger.of(context).showSnackBar(

                      const SnackBar(
                        content: Text("Password doesn't match"),
                      ),

                    );

                    return;

                  }

                  try{

await AuthService().register(
  emailController.text.trim(),
  passwordController.text.trim(),
);

                    if(!mounted) return;

                    ScaffoldMessenger.of(context).showSnackBar(

                      const SnackBar(
                        content: Text("Account created successfully"),
                      ),

                    );

                    Navigator.pushReplacementNamed(
                      context,
                      "/login",
                    );

                  }catch(e){

                    ScaffoldMessenger.of(context).showSnackBar(

                      SnackBar(
                        content: Text(e.toString()),
                      ),

                    );

                  }

                },

                child: const Text(
                  "REGISTER",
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

                const Text("Already have an account?"),

                TextButton(

                  onPressed: (){

                    Navigator.pop(context);

                  },

                  child: const Text("Login"),

                )

              ],

            )

          ],

        ),

      ),

    );

  }

}