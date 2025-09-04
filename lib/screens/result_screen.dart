import 'package:bmi_calc/screens/result.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final weight;
  final height;
  const ResultScreen({super.key, required this.weight, required this.height});

  @override
  Widget build(BuildContext context) {
    double finalHeight = height / 100;

    double value = weight / (finalHeight * finalHeight);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff24263B),
        elevation: 25,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          "BMI Calculator",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Your Result",
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 25),
            Container(
              width: double.infinity,
              height: 503,
              decoration: BoxDecoration(
                color: Color(0xff333244),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  SizedBox(height: 58),
                  Text(
                    bmiText(value).text,
                    style: TextStyle(
                      color: bmiText(value).color,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 33),
                  Text(
                    value.toStringAsFixed(2),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 64,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 60),

                  Text(
                    bmiText(value).description,
                    style: TextStyle(
                      fontSize: 17,

                      fontWeight: FontWeight.w500,
                      color: Color.fromARGB(255, 255, 255, 255),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: InkWell(
        onTap: () {
          Navigator.pop(context);
        },
        child: Container(
          width: double.infinity,
          height: 100,

          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(40),
              topLeft: Radius.circular(40),
            ),
            color: Color(0xffE83D67),
          ),
          alignment: Alignment.center,
          child: Text(
            "Re Calculate",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

BmiResult bmiText(double value) {
  if (value <= 18.4) {
    return BmiResult(
      text: "Underweight",
      description:
          "Below normal weight, may cause weak immunity and low energy.",
      color: Colors.yellow,
    );
  } else if (value >= 18.5 && value <= 24.9) {
    return BmiResult(
      text: "Normal",
      description: "Healthy balanced weight, lowest risk of diseases.",
      color: Colors.green,
    );
  } else if (value >= 25.0 && value <= 39.9) {
    return BmiResult(
      text: "Overweight",
      description:
          "Above normal weight, increases risk of future health problems.",
      color: Colors.orange,
    );
  } else {
    return BmiResult(
      text: "Obese",
      description: "Very high weight, major risk for chronic diseases.",
      color: Colors.red,
    );
  }
}
