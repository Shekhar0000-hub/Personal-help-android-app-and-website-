
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError(
          'Personal Help is not configured for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDwk31RYKWycxuTfAEwXNi9Jf1KhwlywdE',
    appId: '1:26800180303:web:170ca8a72730175404ee3a',
    messagingSenderId: '26800180303',
    projectId: 'personal-help-8002c',
    authDomain: 'personal-help-8002c.firebaseapp.com',
    databaseURL:
        'https://personal-help-8002c-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'personal-help-8002c.firebasestorage.app',
    measurementId: 'G-1Q9DP434F2',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDBM-a9rlZgDpIjqI3npsLf3dcK7nRq2KM',
    appId: '1:26800180303:android:e9c2b11601a7380504ee3a',
    messagingSenderId: '26800180303',
    projectId: 'personal-help-8002c',
    databaseURL:
        'https://personal-help-8002c-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'personal-help-8002c.firebasestorage.app',
  );
}
