import 'package:flutter/material.dart';
import 'package:islamii/utils/Appcolor.dart';
import 'package:islamii/logic/sebha_controller.dart';
import 'package:islamii/utils/Appimages.dart';
import 'package:islamii/widgets/tasbeeh.dart';
import 'package:provider/provider.dart';

class SebhaScreen extends StatelessWidget {
  const SebhaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SebhaController(),
      child: Consumer<SebhaController>(
        builder: (context, controller, child) {
          return Scaffold(
            backgroundColor:Appcolor.black,

            body: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    
                    Appimages.sebhabackground,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    color: Colors.black.withOpacity(0.35),
                  ),
                ),
            
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                  ),
                  child: Column(
                    children: [
            
                      const SizedBox(height: 10),

                      SafeArea(
                        child: Image.asset(
                          Appimages.logoimage,
                          width: 261,
                          height: 171,
                          fit: BoxFit.contain,
                        ),
                      ),
            
                      const SizedBox(height: 2),
                      const Text(
                        "سَبِّحِ اسْمَ رَبِّكَ الأعلى  ",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
            
                      const SizedBox(height: 12),
  
                      Expanded(
                        child: Center(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              AnimatedRotation(
                                turns: controller.turns,
                                duration: const Duration(
                                  milliseconds: 200,
                                ),
                                child: Image.asset(
                                  "assets/images/sebha.png",
                                  width: 285,
                                  height: 285,
                                  fit: BoxFit.contain,
                                ),
                              ),
            
                              Tasbeeh(
                                zekr: controller.azkar[
                                    controller.currentZikr],
                                counter: controller.counter,
                                onTap: controller.tasbeeh,
                              ),
                            ],
                          ),
                        ),
                      ),
            
                      Padding(
                        padding: const EdgeInsets.only(
                          bottom: 12,
                        ),
                        child: ElevatedButton.icon(
                          onPressed: controller.reset,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Appcolor.primary,
                            foregroundColor: Appcolor.black,
                            elevation: 3,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 25,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(30),
                            ),
                          ),
                          icon: const Icon(
                            Icons.refresh,
                            size: 22,
                          ),
                          label: const Text(
                            " التصفير",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
