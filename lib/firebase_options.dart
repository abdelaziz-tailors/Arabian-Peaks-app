// File generated manually using Firebase configuration.
// ignore_for_file: lines_longer_than_80_chars, avoid_classes_with_only_static_members

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError('DefaultFirebaseOptions have not been configured for macOS.');
      case TargetPlatform.windows:
        throw UnsupportedError('DefaultFirebaseOptions have not been configured for Windows.');
      case TargetPlatform.linux:
        throw UnsupportedError('DefaultFirebaseOptions have not been configured for Linux.');
      default:
        throw UnsupportedError('DefaultFirebaseOptions are not supported for this platform.');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCSk5jrKSrwYvK1G71s1EIPtJ8gXKRCtAE',
    appId: '1:114623138618:android:73690d9384cc0dff7c1e03',
    messagingSenderId: '114623138618',
    projectId: 'arabian-peaks-73e0a',
    storageBucket: 'arabian-peaks-73e0a.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDtKTlXMkbn40Vcilqwoaozvk7UICztPD0',
    appId: '1:114623138618:ios:768e4214fcb931bc7c1e03',
    messagingSenderId: '114623138618',
    projectId: 'arabian-peaks-73e0a',
    storageBucket: 'arabian-peaks-73e0a.firebasestorage.app',
    iosBundleId: 'com.arabian.peaks',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyD97SA-J4dyil6qC6f20OUzzigrMDnF8HQ',
    appId: '1:114623138618:web:e63ef85e1f1e84d27c1e03',
    messagingSenderId: '114623138618',
    projectId: 'arabian-peaks-73e0a',
    authDomain: 'arabian-peaks-73e0a.firebaseapp.com',
    storageBucket: 'arabian-peaks-73e0a.firebasestorage.app',
  );

}