

import 'package:flutter/material.dart';

class TopContainer extends StatelessWidget {
  const TopContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
      
   height: 50,
   width: 360,
   
   decoration: BoxDecoration(
    color: Color(0xff24263B),
    borderRadius: BorderRadius.vertical(top: Radius.circular(16))
   ),
   child: Center(
     child: Text("BMI Calculator",style: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight(600),
      color: Color(0xffFFFFFF)
     ),),
   ),
    );
  }
}