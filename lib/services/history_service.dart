import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HistoryService {

  static Future<void> savePrediction({
    required String result,
    required double probability,
  }) async {

    try {

      final uid = FirebaseAuth.instance.currentUser!.uid;

      await FirebaseFirestore.instance
          .collection("users")
          .doc(uid)
          .collection("history")
          .add({

        "result": result,
        "probability": probability,
        "createdAt": Timestamp.now(),

      });

      print("History berhasil disimpan");

    } catch (e) {

      print("ERROR FIRESTORE");
      print(e);

    }

  }

}