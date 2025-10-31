import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:flutter_tts/flutter_tts.dart';

class FinalOnBoarding extends StatefulWidget {
  const FinalOnBoarding({super.key});

  @override
  State<FinalOnBoarding> createState() => _FinalOnBoardingState();
}

class _FinalOnBoardingState extends State<FinalOnBoarding> {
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
      "Practice with me daily and watch your fluency level go up.",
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
                          percent: 1,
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
                    "Practice with me daily and watch your fluency level go up.",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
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
                        vertical: 10, horizontal: 20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6B38FB),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(Icons.play_arrow, color: Colors.white, size: 30),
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
                  Navigator.pushNamed(context, '/TranslatorScreen');
                },
                child: Container(
                  width: width * 0.9,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFB387FF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    "Lets Go! 🚀",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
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
