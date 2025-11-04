import 'package:flutter/material.dart';
import 'dart:async';
import 'Mainscreen.dart'; 

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Navigasi setelah 3 detik
    Timer(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const MainScreen()), 
        // MainScreen akan berisi BottomNavigationBar
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white, 
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Image(
              image: AssetImage('assets/perlutukang.jpg'),
              height: 150,
            ),
            SizedBox(height: 16.0),
            Text(
              'PerluTukang',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                // Sesuaikan warna dan font
              ),
            ),
      ],
        ),
      ),
    );
  }
}