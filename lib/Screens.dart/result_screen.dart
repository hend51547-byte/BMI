import 'package:flutter/material.dart';
import 'package:new_task/customs.dart/bottom_container.dart';
import 'package:new_task/customs.dart/top_container.dart';

class ResultScreen extends StatefulWidget {
  final double bmi;
  const ResultScreen({super.key, required this.bmi});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  double value = 150;
  double weigth = 60;
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              TopContainer(),
              Text(
                "Your Result",
                textAlign: TextAlign.start,
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight(700),
                  color: Color(0xffFFFFFF),
                ),
              ),
              SizedBox(height: 25),
              Container(
                width: 319,
                height: 503,
                decoration: BoxDecoration(
                  color: Color(0xff333244),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 58),
                    Text(
                      "Normal",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight(700),
                        color: Color(0xff21BF73),
                      ),
                    ),
                    SizedBox(height: 33),

                    Text(
                     widget. bmi.toStringAsFixed(2),
                      style: TextStyle(
                        fontSize: 64,
                        fontWeight: FontWeight(700),
                        color: Color(0xffFFFFFF),
                      ),
                    ),
                    SizedBox(height: 60),

                    Text(
                      "You Have a Normal Body Weight,\n Good Job.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight(500),
                        color: Color(0xff8B8C9E),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 49),
              InkWell(
                onTap: () => Navigator.pop(context),
                child: BottomContainer(
                  title: "Re - Calculate",
                  calculate: () => setState(() {}),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
