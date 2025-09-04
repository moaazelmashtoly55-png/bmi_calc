import 'package:bmi_calc/screens/result_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isMale = false;
  int slider = 150;
  int weight = 60;
  int age = 21;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("BMI Calculator"),
        elevation: 25,
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 26),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,

              //-------------------cont male----------------
              children: [
                InkWell(
                  onTap: () {
                    setState(() {
                      isMale = true;
                    });
                  },
                  child: Expanded(
                    child: Container(
                      width: 155,
                      height: 180,
                      decoration: BoxDecoration(
                        color: isMale ? (Colors.blue) : Color(0xff24263B),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.male, size: 130, color: Colors.white),
                          Text(
                            "male",
                            style: TextStyle(
                              color: Color.fromARGB(255, 255, 255, 255),
                              fontSize: 20,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                //----------------------cont female-----------------------------
                InkWell(
                  onTap: () {
                    setState(() {
                      isMale = false;
                    });
                  },
                  child: Expanded(
                    child: Container(
                      width: 155,
                      height: 180,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: isMale ? Color(0xff24263B) : Color(0xffE83D67),
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.female, size: 130, color: Colors.white),
                          Text(
                            "female",
                            style: TextStyle(
                              color: Color.fromARGB(255, 255, 255, 255),
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 25),
            //-------------------containar height-----------------------
            Container(
              width: double.infinity,
              height: 220,
              decoration: BoxDecoration(
                color: Color(0xff333244),
                borderRadius: BorderRadius.circular(12),
              ),

              child: Column(
                children: [
                  SizedBox(height: 25),
                  Text(
                    "Height",
                    style: TextStyle(
                      color: Color.fromARGB(255, 196, 197, 211),
                      fontSize: 20,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: slider.toString(),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 40,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        TextSpan(
                          text: "cm",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  //-----------------slider----------
                  Slider(
                    min: 0,
                    max: 300,
                    value: slider.toDouble(),
                    onChanged: (value) {
                      setState(() {
                        slider = value.toInt();
                      });
                    },
                    activeColor: Color(0xffE83D67),
                  ),
                ],
              ),
            ),
            SizedBox(height: 29),
            //--------------------cont weight-------------------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,

              children: [
                Expanded(
                  child: Container(
                    width: 155,
                    height: 180,
                    decoration: BoxDecoration(
                      color: Color(0xff333244),
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Weight",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w300,
                            color: Color(0xff8B8C9E),
                          ),
                        ),
                        Text(
                          weight.toString(),
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 21),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            InkWell(
                              onTap: () {
                                if (weight > 0) {
                                  setState(() {
                                    weight--;
                                  });
                                }
                              },
                              child: Container(
                                width: 40,
                                height: 42,

                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(
                                    255,
                                    127,
                                    127,
                                    127,
                                  ),
                                  borderRadius: BorderRadius.circular(100),
                                ),

                                child: Icon(
                                  Icons.remove,
                                  color: Colors.white,
                                  size: 32,
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                setState(() {
                                  weight++;
                                });
                              },
                              child: Container(
                                width: 40,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(
                                    255,
                                    127,
                                    127,
                                    127,
                                  ),
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                child: Icon(
                                  Icons.add,
                                  color: Colors.white,
                                  size: 32,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                //-------------------------cont age--------------------------------
                SizedBox(width: 10),
                Expanded(
                  child: Container(
                    width: 155,
                    height: 180,
                    decoration: BoxDecoration(
                      color: Color(0xff333244),
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Age",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w300,
                            color: Color(0xff8B8C9E),
                          ),
                        ),
                        Text(
                          age.toString(),
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 21),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            InkWell(
                              onTap: () {
                                if (age > 0) {
                                  setState(() {
                                    age--;
                                  });
                                }
                              },
                              child: Container(
                                width: 40,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(
                                    255,
                                    127,
                                    127,
                                    127,
                                  ),
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                child: Icon(
                                  Icons.remove,
                                  color: Colors.white,
                                  size: 32,
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                setState(() {
                                  age++;
                                });
                              },
                              child: Container(
                                width: 40,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(
                                    255,
                                    127,
                                    127,
                                    127,
                                  ),
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                child: Icon(
                                  Icons.add,
                                  color: Colors.white,
                                  size: 32,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  ResultScreen(height: slider, weight: weight),
            ),
          );
        },
        child: Container(
          alignment: Alignment.center,
          width: double.infinity,
          height: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(40),
              topLeft: Radius.circular(40),
            ),
            color: Color(0xffE83D67),
          ),
          child: Text(
            "Calculate",
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
