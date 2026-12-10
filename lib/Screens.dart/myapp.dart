

import 'package:flutter/material.dart';
import 'package:new_task/Screens.dart/home_screen.dart';
import 'package:new_task/Screens.dart/result_screen.dart';

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      home:HomeScreen() ,
    );
  }
}