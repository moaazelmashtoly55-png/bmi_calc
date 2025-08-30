import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
              children: [
                Expanded(
                  child: Container(
                    width: 155,
                    height: 180,
                    decoration: BoxDecoration(
                      color: Color(0xff24263B),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Icon(Icons.male, size: 130, color: Colors.white),
                        Text(
                          "male",
                          style: TextStyle(
                            color: Color(0xff8B8C9E),
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Container(
                    width: 155,
                    height: 180,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Color(0xff24263B),
                    ),
                    child: Column(
                      children: [
                        Icon(Icons.female, size: 130, color: Colors.white),
                        Text(
                          "female",
                          style: TextStyle(
                            color: Color(0xff8B8C9E),
                            fontSize: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 25),
            //-------------------containar 2-----------------------
            Container(
              width: double.infinity,
              height: 220,
              decoration: BoxDecoration(
                color: Color(0xff333244),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Height",
                    style: TextStyle(
                      color: Color.fromARGB(255, 196, 197, 211),
                      fontSize: 20,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "150",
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

                  Slider(
                    min: 0,
                    max: 300,
                    value: 150,
                    onChanged: (value) {},
                    activeColor: Color(0xffE83D67),
                  ),
                ],
              ),
            ),
            SizedBox(height: 29), //---------------------------------------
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
                          "60",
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
                            Container(
                              width: 40,
                              height: 42,
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 127, 127, 127),
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: Icon(
                                Icons.remove,
                                color: Colors.white,
                                size: 32,
                              ),
                            ),
                            Container(
                              width: 40,
                              height: 42,
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 127, 127, 127),
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: Icon(
                                Icons.add,
                                color: Colors.white,
                                size: 32,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                //---------------------------------------------------------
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
                          "21",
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
                            Container(
                              width: 40,
                              height: 42,
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 127, 127, 127),
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: Icon(
                                Icons.remove,
                                color: Colors.white,
                                size: 32,
                              ),
                            ),
                            Container(
                              width: 40,
                              height: 42,
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 127, 127, 127),
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: Icon(
                                Icons.add,
                                color: Colors.white,
                                size: 32,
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
      bottomNavigationBar: Container(
        alignment: Alignment.center,
        width: double.infinity,
        height: 100,
        decoration: BoxDecoration(color: Color(0xffE83D67)),
        child: Text(
          "Calculate",
          style: TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
