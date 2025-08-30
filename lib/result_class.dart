import 'package:bmi_calc/screens/result_screen.dart';
import 'package:flutter/material.dart';

class BmiResult extends StatelessWidget {
  const BmiResult({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xff1C2135),
        appBarTheme: AppBarTheme(),
      ),

      home: ResultScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
