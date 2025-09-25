import 'package:flutter/material.dart';
import 'package:quran_app/screens/home_screen.dart';
import 'dart:async';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // الانتقال لصفحة Home بعد 3 ثواني
 Timer(Duration(seconds: 2),(){

  Navigator.pushReplacement(context,MaterialPageRoute(builder:(context)=> HomeScreen()
  ));
 }
 
 
 
 );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white, // الخلفية بيضاء بسيطة
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/img/splash.jpg', // صورة صغيرة للقرآن لو عندك
                width: 150,
                height: 150,
              ),
              const SizedBox(height: 20),
              const Text(
                "تطبيق القرآن الكريم",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontFamily:'Amiri' ,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
