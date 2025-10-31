import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Onboarding1 extends StatefulWidget {
  const Onboarding1({super.key});

  @override
  State<Onboarding1> createState() => _Onboarding1State();
}

class _Onboarding1State extends State<Onboarding1> {
  final FlutterTts flutterTts = FlutterTts();

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  Future<void> handleSpeak() async {
    await flutterTts.stop();
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.speak(
      "Hey there! I'm Lingua Pro, here to help you learn and level up your English.",
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFF141316),
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Main content
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),

                // Top bar: back + progress
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 50.0),
                        child: LinearPercentIndicator(
                          percent: 0.3,
                          lineHeight: 6,
                          barRadius: const Radius.circular(10),
                          backgroundColor: const Color(0xFF2b2b2b),
                          progressColor: const Color(0xFFF2B237),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // Character image
                Image.asset(
                  "assets/girlpic1.png",
                  width: width * 0.65,
                  height: height * 0.35,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 20),

                // Title
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "Hey there! I'm Lingua Pro, here to help you learn and level up your English.",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                const SizedBox(height: 30),

                // Tap to play button
                GestureDetector(
                  onTap: handleSpeak,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 8, horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF8B5CF6),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(Icons.play_arrow, color: Colors.white, size: 25),
                        SizedBox(width: 6),
                        Text(
                          "Tap to Play",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Divider line near bottom
            Positioned(
              bottom: 108,
              child: Container(
                width: width,
                height: 1,
                color: const Color(0xFF2b2b2b),
              ),
            ),

            // Main button at bottom
            Positioned(
              bottom: 30,
              child: GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, '/onboarding3');
                },
                child: Container(
                  width: width * 0.9,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFB387FF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    "Hello!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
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
