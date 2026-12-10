import 'package:flutter/material.dart';

class BottomContainer extends StatelessWidget {
  final String title;
  final VoidCallback calculate;

  const BottomContainer({super.key, required this.title,required this.calculate});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 360,
      height: 100,
      decoration: BoxDecoration(
        color: Color(0xffE83D67),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
      ),
      child: Center(
        child: Text(
          title,
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight(600),
            color: Color(0xffFFFFFF),
          ),
        ),
      ),
    );
  }
}
