import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final result =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    // Sesuaikan dengan response Flask
    final bool isDiabetes = result["result"] == "High Risk";

    final double probability =
        (result["probability"] as num).toDouble();

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        title: const Text("Prediction Result"),
        centerTitle: true,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              CircleAvatar(
                radius: 60,
                backgroundColor: isDiabetes
                    ? Colors.red.shade100
                    : Colors.green.shade100,

                child: Icon(
                  isDiabetes
                      ? Icons.warning_amber_rounded
                      : Icons.check_circle,

                  size: 65,

                  color: isDiabetes
                      ? Colors.red
                      : Colors.green,
                ),
              ),

              const SizedBox(height: 25),

              Text(
                isDiabetes
                    ? "High Diabetes Risk"
                    : "Low Diabetes Risk",

                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,

                  color: isDiabetes
                      ? Colors.red
                      : Colors.green,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                "${probability.toStringAsFixed(1)} %",

                style: const TextStyle(
                  fontSize: 46,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                isDiabetes
                    ? "Your prediction indicates a high risk of diabetes.\nPlease consult a healthcare professional for further examination."
                    : "Your prediction indicates a low risk of diabetes.\nKeep maintaining a healthy lifestyle.",

                textAlign: TextAlign.center,

                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 45),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(

                  onPressed: () {

                    Navigator.popUntil(
                      context,
                      ModalRoute.withName("/home"),
                    );

                  },

                  child: const Text(
                    "Back to Home",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                    ),
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}