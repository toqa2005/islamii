import 'package:flutter/material.dart';
import 'package:islamii/screen/hadeeth.dart';
import 'package:islamii/screen/quran.dart';
import 'package:islamii/screen/radioscreen.dart';
import 'package:islamii/screen/sebhascreen.dart';
import 'package:islamii/screen/timescreen.dart';
import 'package:islamii/utils/bottomnav.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int currentIndex = 0;

  final List<Widget> screens = const [
    quranscreen(),
    hadeethscreen(),
    SebhaScreen(),
    RadioScreen(),
    Timescreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],

      bottomNavigationBar: BottomNavBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}