import 'package:flutter/material.dart';
import 'pages/home.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

const navy = Color(0xFF0B2545);
const accent = Color(0xFF1E88E5);

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // nécessaire pour Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // utilise firebase_options.dart
  );
  runApp(const SEJOURNIApp());
}

class SEJOURNIApp extends StatelessWidget {
  const SEJOURNIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SEJOURNI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: navy,
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: navy,
          secondary: accent,
        ),
        scaffoldBackgroundColor: navy,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(56, 0, 0, 0),
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      home: HomePage(),
    );
  }
}