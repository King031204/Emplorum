import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyD2pXsAWsG8kKyG3dcOO3aUnwmAi3Sy3gc",
            authDomain: "emplorum-618map.firebaseapp.com",
            projectId: "emplorum-618map",
            storageBucket: "emplorum-618map.firebasestorage.app",
            messagingSenderId: "621029029066",
            appId: "1:621029029066:web:61020104fb79c5b6b6f033"));
  } else {
    await Firebase.initializeApp();
  }
}
