import 'package:flutter/material.dart';

class MyCircleIcon extends StatelessWidget {
  final Icon icon;
  final void Function()? onTap;
  final Color color;
  const MyCircleIcon({
    super.key,
    required this.icon,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.translucent,
      child: Container(
        margin: EdgeInsets.only(right: 10),
        padding: EdgeInsets.all(6),
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: icon,
      ),
    );
  }
}
