import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../services/history_service.dart';

class PredictScreen extends StatefulWidget {
  const PredictScreen({super.key});

  @override
  State<PredictScreen> createState() => _PredictScreenState();
}

class _PredictScreenState extends State<PredictScreen> {
  final ageController = TextEditingController();
  final bmiController = TextEditingController();
  final hba1cController = TextEditingController();
  final glucoseController = TextEditingController();

  String gender = "Female";

  bool hypertension = false;
  bool heartDisease = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        title: const Text("Diabetes Prediction"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "Fill Your Health Information",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Please enter your health information below.",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 28),

            /// Gender
            const Text(
              "Gender",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              value: gender,
              decoration: _inputDecoration("Select gender"),
              items: const [

                DropdownMenuItem(
                  value: "Female",
                  child: Text("Female"),
                ),

                DropdownMenuItem(
                  value: "Male",
                  child: Text("Male"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  gender = value!;
                });
              },
            ),

            const SizedBox(height: 22),

            _field(
              "Age",
              "Example: 25",
              ageController,
            ),

            const SizedBox(height: 22),

            _field(
              "BMI",
              "Example: 23.5",
              bmiController,
            ),

            const SizedBox(height: 22),

            _field(
              "HbA1c Level (%)",
              "Example: 5.8",
              hba1cController,
            ),

            const SizedBox(height: 22),

            _field(
              "Blood Glucose Level (mg/dL)",
              "Example: 140",
              glucoseController,
            ),

            const SizedBox(height: 28),

            Card(
              elevation: 0,
              color: Colors.white,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),

              child: SwitchListTile(
                title: const Text("Hypertension"),

                subtitle: const Text(
                  "Turn ON if you have high blood pressure.",
                ),

                value: hypertension,

                onChanged: (value) {
                  setState(() {
                    hypertension = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 16),

            Card(
              elevation: 0,
              color: Colors.white,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),

              child: SwitchListTile(
                title: const Text("Heart Disease"),

                subtitle: const Text(
                  "Turn ON if you have a history of heart disease.",
                ),

                value: heartDisease,

                onChanged: (value) {
                  setState(() {
                    heartDisease = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 35),

            SizedBox(
              width: double.infinity,
              height: 58,

              child: ElevatedButton(
           onPressed: () async {

  final result = await ApiService.predict(

    gender: gender == "Male" ? 1 : 0,

    age: double.parse(ageController.text),

    hypertension: hypertension,

    heartDisease: heartDisease,

    bmi: double.parse(bmiController.text),

    hba1c: double.parse(hba1cController.text),

    glucose: double.parse(glucoseController.text),

  );

  // Simpan ke Firebase
  await HistoryService.savePrediction(

    result: result["result"],

    probability: (result["probability"] as num).toDouble(),

  );

  if (!context.mounted) return;

  Navigator.pushNamed(

    context,

    "/result",

    arguments: result,

  );

},

                child: const Text(
                  "Predict Diabetes Risk",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  Widget _field(
    String label,
    String hint,
    TextEditingController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 8),

        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),

          decoration: _inputDecoration(hint),
        ),
      ],
    );
  }

  static InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,

      hintStyle: const TextStyle(
        color: Colors.grey,
      ),

      filled: true,
      fillColor: Colors.white,

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 18,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: Color(0xff2563EB),
          width: 1.5,
        ),
      ),
    );
  }
}