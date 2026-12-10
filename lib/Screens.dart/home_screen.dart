import 'package:flutter/material.dart';
import 'package:new_task/Screens.dart/result_screen.dart';
import 'package:new_task/customs.dart/bottom_container.dart';
import 'package:new_task/customs.dart/square_container.dart';
import 'package:new_task/customs.dart/square_custom2.dart';
import 'package:new_task/customs.dart/top_container.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double value = 150;
  double weigth = 60;
  double age = 26;
  double? result;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const TopContainer(),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(left: 21),
                child: const Row(
                  children: [
                    SquareContainer1(
                      color: Color(0xff24263B),
                      label: "Male",
                      icon: Icons.male,
                    ),

                    SizedBox(width: 9),

                    SquareContainer1(
                      color: Color(0xff333244),
                      label: "Female",
                      icon: Icons.female,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.only(top: 27),
                width: 319,
                height: 189,
                decoration: BoxDecoration(
                  color: Color(0xff333244),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      "Height",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight(300),
                        color: Color(0xff8B8C9E),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: value.round().toString(),
                            style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight(700),
                              color: Color(0xffFFFFFF),
                            ),
                          ),
                          TextSpan(
                            text: "cm",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight(500),
                              color: Color(0xffFFFFFF),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),

                    Slider(
                      max: 200,
                      min: 1,
                      value: value,
                      onChanged: (v) {
                        setState(() {
                          value = v;
                        });
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 29),
              Padding(
                padding: const EdgeInsets.only(left: 21),
                child: Row(
                  children: [
                    SquareCustom2(
                      title: "Weight",
                      counter: weigth.toString(),
                      color: Color(0xff24263B),
                      adding: () => setState(() {
                        weigth++;
                      }),
                      removing: () => setState(() {
                        if (weigth > 0) weigth--;
                      }),
                    ),
                    SizedBox(width: 9),
                    SquareCustom2(
                      title: "Age",
                      counter: age.toString(),
                      color: Color(0xff333244),
                      removing: () => setState(() {
                        if (age > 0) age--;
                      }),
                      adding: () => setState(() {
                        age++;
                      }),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 27),
              InkWell(
                onTap: () {
                  double h = value / 100;
                  double bmi = weigth / (h * h);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return ResultScreen(bmi:bmi);
                      },
                    ),
                  );
                },
                child: BottomContainer(
                  title: "Calculate",
                  calculate: () => setState(() {
                    result = (weigth / (value / 100) * (value / 100));
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
