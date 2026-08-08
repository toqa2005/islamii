import 'package:flutter/material.dart';
import 'package:islamii/utils/Appcolor.dart';
import 'package:islamii/utils/Appimages.dart';
import 'package:islamii/widgets/radiocard.dart';
import 'package:islamii/data/radiodata.dart';

class RadioScreen extends StatefulWidget {
  const RadioScreen({super.key});

  @override
  State<RadioScreen> createState() => _RadioScreenState();
}

class _RadioScreenState extends State<RadioScreen> {
  int selectedTab = 0;

  final List<String> reciters = [
    "Ibrahim Al-Akdar",
    "Akram Alalaqmi",
    "Majed Al-Enezi",
    "Malik shaibat Alhamed",
  ];

  @override
  Widget build(BuildContext context) {
    final List currentList =
        selectedTab == 0 ? RadioData.radios : reciters;

    return Scaffold(
      backgroundColor: Appcolor.black,

      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              Appimages.radiobackground,
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.35),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Image.asset(
                  Appimages.logoimage,
                  height: 150,
                  width: 180,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 5),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),

                  child: Row(
                    children: [
                      // RADIO
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedTab = 0;
                            });
                          },

                          child: AnimatedContainer(
                            duration:
                                const Duration(milliseconds: 200),

                            height: 40,

                            alignment: Alignment.center,

                            decoration: BoxDecoration(
                              color: selectedTab == 0
                                  ? Appcolor.primary
                                  : Appcolor.black.withOpacity(0.7),

                              borderRadius:
                                  BorderRadius.circular(10),
                            ),

                            child: Text(
                              "Radio",
                              style: TextStyle(
                                color: selectedTab == 0
                                    ? Appcolor.black
                                    : Appcolor.white,

                                fontSize: 13,

                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 8),

                      // RECITERS
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedTab = 1;
                            });
                          },

                          child: AnimatedContainer(
                            duration:
                                const Duration(milliseconds: 200),

                            height: 40,

                            alignment: Alignment.center,

                            decoration: BoxDecoration(
                              color: selectedTab == 1
                                  ? Appcolor.primary
                                  : Appcolor.black.withOpacity(0.7),

                              borderRadius:
                                  BorderRadius.circular(10),
                            ),

                            child: Text(
                              "Reciters",
                              style: TextStyle(
                                color: selectedTab == 1
                                    ? Appcolor.black
                                    : Appcolor.white,

                                fontSize: 13,

                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 5,
                    ),

                    physics:
                        const BouncingScrollPhysics(),

                    itemCount: currentList.length,

                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(
                          bottom: 8,
                        ),

                        child: RadioCard(
                          title: currentList[index],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}