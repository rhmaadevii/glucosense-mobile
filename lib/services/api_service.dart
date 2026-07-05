import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  //railway deploys
  static const String baseUrl = "https://glucosense-backend-production-f027.up.railway.app";

  // Windows Desktop
 // static const String baseUrl = "http://127.0.0.1:5000";

  // Android Emulator
  // static const String baseUrl = "http://10.0.2.2:5000";

  // HP Asli
  // static const String baseUrl = "http://10.38.94.213:5000";

  static Future<Map<String, dynamic>> predict({
    required int gender,
    required double age,
    required bool hypertension,
    required bool heartDisease,
    required double bmi,
    required double hba1c,
    required double glucose,
  }) async {

    final response = await http.post(
      Uri.parse("$baseUrl/predict"),

      headers: {
        "Content-Type": "application/json",
      },

      body: jsonEncode({
        "gender": gender,
        "age": age,
        "hypertension": hypertension ? 1 : 0,
        "heartDisease": heartDisease ? 1 : 0,
        "bmi": bmi,
        "hba1c": hba1c,
        "glucose": glucose,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to predict");
    }
  }
}