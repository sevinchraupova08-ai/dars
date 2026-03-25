import 'package:dars/core/assets/images.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final List<Map<String, dynamic>> pages = [
    {'image': AppImages.onboarding1},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Image(
              image: AssetImage(pages[0]['image']),
              height: 320,
              width: 320,
            ),
            Text(
              "Your Bookish Soulmate\n Awaits",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
              textAlign: TextAlign.center,
            ),
            Text(
              "Let us be your guide to the perfect read.\n Discover books tailored to your tastes\n for a truly rewarding experience.",
            ),
            SizedBox(height: 20),
            Container(
              height: 56,
              width: 350,

              decoration: BoxDecoration(
                color: Color(0xFF54408C),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    "Get Started",
                    style: TextStyle(
                      color: Color(0xFFFFFFFF),
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
            
            Container(
              height: 56,
              width: 350,

              decoration: BoxDecoration(
                color: Color(0xFFFFFFFF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    "Get Started",
                    style: TextStyle(
                      color: Color(0XFF54408C),

                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
