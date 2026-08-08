import 'package:flutter/material.dart';
import 'package:islamii/utils/Appcolor.dart';

class RadioCard extends StatelessWidget {
  final String title;

  const RadioCard({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Appcolor.primary,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Opacity(
              opacity: .15,
              child: Image.asset(
                "assets/images/sound.png",
                fit: BoxFit.cover,
                height: 60,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    color: Appcolor.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: const [
                    Icon(
                      Icons.skip_previous_rounded,
                      size: 36,
                    ),
                    SizedBox(width: 18),
                    Icon(
                      Icons.play_circle_fill_rounded,
                      size: 60,
                    ),
                    SizedBox(width: 18),
                    Icon(
                      Icons.skip_next_rounded,
                      size: 36,
                    ),
                  ],
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}