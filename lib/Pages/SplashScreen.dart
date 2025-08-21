import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart' show GoogleFonts;
import 'package:joke/Pages/Home.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
   @override
  void initState() {
    super.initState();
    // Timer untuk pindah otomatis ke HomeScreen
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[100], // warna cerah biar fun
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo atau emoji
            
            Text(
              'Joke App',
              style: GoogleFonts.chewy(
                fontSize: 90,
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 85, 154, 207),
              ),
            ),
            const SizedBox(height: 40),
            const CircularProgressIndicator(color: Color.fromARGB(255, 142, 142, 142)),
          ],
        ),
      ),
    );
  }
}