import 'package:flutter/material.dart';

class SquareContainer1 extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const SquareContainer1({super.key,  required this .color, required this.label,required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
     padding: EdgeInsets.symmetric(vertical: 17),
      width: 155,
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: color)
      ,
      child: Column(children: [Icon(icon, size:  120,color: Color(0xffffffff),),
       Text(label,style: TextStyle(
        fontSize: 20,
        color: Color(0xff8B8C9E),
        fontWeight: FontWeight(400)
       ),),
      
      
      ]),
    );
  }
}
