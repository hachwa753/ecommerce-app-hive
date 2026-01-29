import 'package:flutter/material.dart';

class MyListContainer extends StatelessWidget {
  final String title;
  final void Function()? onTap;
  const MyListContainer({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: Colors.deepPurple,
        ),
        margin: EdgeInsets.only(right: 7),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
