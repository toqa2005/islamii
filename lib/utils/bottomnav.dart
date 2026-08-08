import 'package:flutter/material.dart';
import 'package:islamii/utils/Appcolor.dart';
import 'package:islamii/utils/Appimages.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 65,
      decoration: const BoxDecoration(
        color: Appcolor.primary,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _item(
            image: Appimages.quran,
            label: "Quran",
            index: 0,
          ),

          _item(
            image: Appimages.hadeeth,
            label: "Hadith",
            index: 1,
          ),

          _item(
            image: Appimages.sebhaicon,
            label: "Sebha",
            index: 2,
          ),

          _item(
            image: Appimages.radio,
            label: "Radio",
            index: 3,
          ),

          _item(
            image: Appimages.time,
            label: "time",
            index: 4,
          ),
        ],
      ),
    );
  }

  Widget _item({
    required String image,
    required String label,
    required int index,
  }) {
    final bool selected = currentIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () => onTap(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(
            horizontal: 4,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: selected
                ? Appcolor.white.withOpacity(0.35)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                image,
                width: 23,
                height: 23,
                color: Appcolor.black,
              ),

              const SizedBox(height: 3),

              Text(
                label,
                style: TextStyle(
                  color: Appcolor.black,
                  fontWeight: selected
                      ? FontWeight.bold
                      : FontWeight.w500,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}