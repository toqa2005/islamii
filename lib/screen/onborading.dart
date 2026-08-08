import 'package:flutter/material.dart';
import 'package:islamii/utils/Appcolor.dart';
import 'package:islamii/utils/Appimages.dart';
import 'package:islamii/utils/home.dart';
import 'package:islamii/data/onboardingData.dart';

class onboardingScreen extends StatefulWidget {
  const onboardingScreen({super.key});

  @override
  State<onboardingScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<onboardingScreen> {
  final PageController controller = PageController();

  int currentPage = 0;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolor.black,

      body: SafeArea(
        child: Column(
          children: [
            // Logo
            const SizedBox(height: 20),

            Image.asset(Appimages.logoimage, height: 120, width: 250),

            // Pages
            Expanded(
              child: PageView.builder(
                controller: controller,
                itemCount: introPages.length,

                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },

                itemBuilder: (context, index) {
                  final page = introPages[index];

                  return Padding(
                    padding: const EdgeInsets.all(20),

                    child: Column(
                      children: [
                       
                        Expanded(
                          child: Image.asset(page.image, fit: BoxFit.contain),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          page.title,
                          style: const TextStyle(
                            color: Appcolor.primary,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 15),
                        Text(
                          page.description,
                          style: const TextStyle(
                            color: Appcolor.white,
                            fontSize: 16,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 25),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  currentPage == 0
                      ? const SizedBox(width: 70)
                      : TextButton(
                          onPressed: () {
                            controller.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },

                          child: const Text(
                            "Back",
                            style: TextStyle(
                              color: Appcolor.primary,
                              fontSize: 15,
                            ),
                          ),
                        ),
                  Row(
                    children: List.generate(
                      introPages.length,

                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),

                        margin: const EdgeInsets.symmetric(horizontal: 4),

                        width: currentPage == index ? 18 : 8,

                        height: 8,

                        decoration: BoxDecoration(
                          color: currentPage == index
                              ? Appcolor.primary
                              : Appcolor.white.withOpacity(0.4),

                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      if (currentPage == introPages.length - 1) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => Home()),
                        );
                      } else {
                        controller.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      }
                    },

                    child: Text(
                      currentPage == introPages.length - 1 ? "Finish" : "Next",

                      style: const TextStyle(
                        color: Appcolor.primary,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
