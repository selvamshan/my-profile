import 'package:dynamic_path_url_strategy/dynamic_path_url_strategy.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:selvaraj_shanmugam/routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setPathUrlStrategy();
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCsu6pCEK0wdbUGy42BCjntiXIQZMjbj7U",
            authDomain: "selvaraj-shanmugam.firebaseapp.com",
            projectId: "selvaraj-shanmugam",
            storageBucket: "selvaraj-shanmugam.firebasestorage.app",
            messagingSenderId: "769270244379",
            appId: "1:769270244379:web:8c00f2057ea59ffacb84be",
            measurementId: "G-RP79QZXTLN"));
  } else {
    GoogleFonts.config.allowRuntimeFetching = false;
    await Firebase.initializeApp();
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateRoute: (settings) => Routes.generateRoute(settings),
      initialRoute: '/',
    );
  }
}
