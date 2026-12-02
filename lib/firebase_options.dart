import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    throw UnsupportedError(
      'Configured for Web. Run using: flutter run -d chrome',
    );
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBWlNrezvKhZm0BzsWUgb5WtgKcfAjtkbc',
    appId: '1:274645644337:web:a90d099a393af0a5c21110',
    messagingSenderId: '274645644337',
    projectId: 'veloserve-app',
    authDomain: 'veloserve-app.firebaseapp.com',
    storageBucket: 'veloserve-app.firebasestorage.app',
    measurementId: 'G-45712LE3TJ',
  );
}
