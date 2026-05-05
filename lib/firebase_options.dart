
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;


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
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyC3pmR9bwwF5vv3dhpWk68GOJyWWMYCoVU',
    appId: '1:510177671067:web:97c3f6f537f9fce8c1133e',
    messagingSenderId: '510177671067',
    projectId: 'gastos-personales-cc2b1',
    authDomain: 'gastos-personales-cc2b1.firebaseapp.com',
    storageBucket: 'gastos-personales-cc2b1.firebasestorage.app',
    measurementId: 'G-VN2DZ4XFLG',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyA0BhUVrc1brjK54X2SZ4RKwmHI9LxCGNE',
    appId: '1:510177671067:android:f3d11802c83b77a0c1133e',
    messagingSenderId: '510177671067',
    projectId: 'gastos-personales-cc2b1',
    storageBucket: 'gastos-personales-cc2b1.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAKlS8BJyn0iSs0mWVNDLsz5rCg3TpIypI',
    appId: '1:510177671067:ios:5ccbce890bff0e05c1133e',
    messagingSenderId: '510177671067',
    projectId: 'gastos-personales-cc2b1',
    storageBucket: 'gastos-personales-cc2b1.firebasestorage.app',
    iosBundleId: 'com.example.flutterApplication1',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyAKlS8BJyn0iSs0mWVNDLsz5rCg3TpIypI',
    appId: '1:510177671067:ios:5ccbce890bff0e05c1133e',
    messagingSenderId: '510177671067',
    projectId: 'gastos-personales-cc2b1',
    storageBucket: 'gastos-personales-cc2b1.firebasestorage.app',
    iosBundleId: 'com.example.flutterApplication1',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyC3pmR9bwwF5vv3dhpWk68GOJyWWMYCoVU',
    appId: '1:510177671067:web:cb8b8d567964aebcc1133e',
    messagingSenderId: '510177671067',
    projectId: 'gastos-personales-cc2b1',
    authDomain: 'gastos-personales-cc2b1.firebaseapp.com',
    storageBucket: 'gastos-personales-cc2b1.firebasestorage.app',
    measurementId: 'G-3KP4GB9PX1',
  );
}
