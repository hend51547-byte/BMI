import 'package:flutter/material.dart';

class SquareCustom2 extends StatefulWidget {
  final String title;
  final String counter;
  final Color color;
  final VoidCallback adding;
  final VoidCallback removing;

  const SquareCustom2({
    super.key,
    required this.title,
    required this.counter,
    required this.color,
    required this.adding,
    required this.removing,
  });

  @override
  State<SquareCustom2> createState() => _SquareCustom2State();
}

class _SquareCustom2State extends State<SquareCustom2> {
  double counter = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      width: 155,
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: widget.color,
      ),
      child: Column(
        children: [
          Text(
            widget.title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight(300),
              color: Color(0xff8B8C9E),
            ),
          ),
          Text(
            widget.counter.toString(),
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight(700),
              color: Color(0xffFFFFFF),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () {
                  return widget.removing();
                },

                child: Circle(icon: Icons.remove),
              ),
              InkWell(
                onTap: () {
                  return widget.adding();
                },
                child: Circle(icon: Icons.add),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class Circle extends StatelessWidget {
  final IconData icon;
  const Circle({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42,
      width: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(41),
        color: Color(0xff8B8C9E),
      ),
      child: Icon(icon, color: Color(0xffFFFFFF)),
    );
  }
}
