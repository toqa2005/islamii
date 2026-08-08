import 'package:flutter/material.dart';
import 'package:islamii/utils/Appcolor.dart';

class Tasbeeh extends StatelessWidget {
  final String zekr;
  final int counter;
  final VoidCallback onTap;

  const Tasbeeh({
    super.key,
    required this.zekr,
    required this.counter,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 180,
        width: 180,
        decoration: BoxDecoration(
          color: Appcolor.black,
          shape: BoxShape.circle,
          border: Border.all(
            color: Appcolor.primary,
            width: 3,
          ),
          boxShadow: const [
            BoxShadow(
              color: Appcolor.black,
              blurRadius: 15,
              offset: Offset(0, 8),
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              zekr,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Appcolor.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "$counter",
              style: const TextStyle(
                color: Appcolor.primary,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}