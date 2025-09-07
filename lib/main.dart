import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:trevel/screens/login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // Initialize Firebase
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login 3D Firebase',
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}