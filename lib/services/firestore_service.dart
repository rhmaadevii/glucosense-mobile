import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {

  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  Future savePrediction({

    required String email,
    required String result,
    required double probability,

  }) async {

    await firestore.collection("history").add({

      "email": email,

      "result": result,

      "probability": probability,

      "createdAt": Timestamp.now(),

    });

  }

}