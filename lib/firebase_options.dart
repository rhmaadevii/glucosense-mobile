import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {

  static FirebaseOptions get currentPlatform {

    switch (defaultTargetPlatform) {

      case TargetPlatform.android:

        return const FirebaseOptions(

          apiKey: "AIzaSyDoSNBcQF7zY1kUbbpJmSsoNqBhElPuu-s",

          appId: "1:1031034641438:android:0180ceaa5aa6b97601e20f",

          messagingSenderId: "1031034641438",

          projectId: "uas-mlprak",

          storageBucket: "uas-mlprak.firebasestorage.app",

        );

      case TargetPlatform.windows:

        // sementara pakai konfigurasi Android supaya app tidak crash
        return const FirebaseOptions(

          apiKey: "AIzaSyDoSNBcQF7zY1kUbbpJmSsoNqBhElPuu-s",

          appId: "1:1031034641438:android:0180ceaa5aa6b97601e20f",

          messagingSenderId: "1031034641438",

          projectId: "uas-mlprak",

          storageBucket: "uas-mlprak.firebasestorage.app",

        );

      default:
        throw UnsupportedError("Platform not supported");
    }
  }
}