import 'package:flutter/material.dart';
import 'screens/student_profile_screen.dart'; // Pastikan path benar

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kartu Profil Mahasiswa',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: StudentProfileScreen(), // Pastikan class name sama
      debugShowCheckedModeBanner: false,
    );
  }
}
