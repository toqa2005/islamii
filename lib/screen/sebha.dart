import 'package:flutter/material.dart';
import 'package:islamii/utils/Appcolor.dart';

class SebhaScreen extends StatefulWidget {
  const SebhaScreen({super.key});

  @override
  State<SebhaScreen> createState() => _SebhaScreenState();
}

class _SebhaScreenState extends State<SebhaScreen>
    with SingleTickerProviderStateMixin {
  int counter = 0;

  final List<String> azkar = [
    "سبحان الله",
    "الحمد لله",
    "الله أكبر",
    "لا إله إلا الله",
  ];

  int index = 0;

  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
  }

  void onTasbeh() {
    controller.forward(from: 0);

    setState(() {
      counter++;

      if (counter == 33) {
        counter = 0;

        index++;

        if (index == azkar.length) {
          index = 0;
        }
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff202020),
      body: Stack(
        fit: StackFit.expand,
        children: [
          /// Background
          Image.asset("assets/images/sebha_bg.png", fit: BoxFit.cover),

          Container(color: Appcolor.black.withOpacity(.55)),

          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),

                Image.asset("assets/images/logo.png", width: 170),

                const SizedBox(height: 20),

                const Text(
                  "سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَى",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),

                GestureDetector(
                  onTap: onTasbeh,
                  child: RotationTransition(
                    turns: Tween(begin: 0.0, end: .03).animate(controller),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            Image.asset("assets/images/sebha.png", width: 310),

                            Container(
                              width: 310,
                              height: 310,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.black.withOpacity(0.35),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              azkar[index],
                              style: const TextStyle(
                                color: Appcolor.white,
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 15),

                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 28,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: Appcolor.primary,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Text(
                                "$counter",
                                style: const TextStyle(
                                  fontSize: 34,
                                  fontWeight: FontWeight.bold,
                                  color:Appcolor.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const Spacer(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
