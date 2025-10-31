import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:flutter_tts/flutter_tts.dart';

class EnglishGoalScreen extends StatefulWidget {
  const EnglishGoalScreen({super.key});

  @override
  State<EnglishGoalScreen> createState() => _EnglishGoalScreenState();
}

class _EnglishGoalScreenState extends State<EnglishGoalScreen> {
  int? selectedIndex;
  final FlutterTts flutterTts = FlutterTts();

  final List<Map<String, dynamic>> options = [
    {'icon': Icons.workspace_premium, 'text': "Confidence and personal growth"},
    {'icon': Icons.work_outline, 'text': "For interview and better career opportunities"},
    {'icon': Icons.lightbulb_outline, 'text': "Access to global information and knowledge"},
    {'icon': Icons.public, 'text': "Travel and cultural understanding"},
  ];

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  Future<void> handleSpeak() async {
    await flutterTts.stop();
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.speak("Why do you want to learn English?");
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFF141316),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                const SizedBox(height: 25),

                // Top bar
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
                          percent: 0.9,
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

                // Avatar + Speech Bubble Row
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Left Column (Avatar + Play)
                      Column(
                        children: [
                          Image.asset(
                            "assets/girlpic1.png",
                            width: 160,
                            height: 160,
                            fit: BoxFit.contain,
                          ),
                          const SizedBox(height: 10),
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

                      // Right Column (Speech bubble)
                      Container(
                        width: width * 0.52,
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1F1F23),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFF333333)),
                        ),
                        child: const Text(
                          "Why do you want to learn English?",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // Options
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: List.generate(options.length, (index) {
                      final isSelected = selectedIndex == index;
                      return GestureDetector(
                        onTap: () {
                          setState(() => selectedIndex = index);
                        },
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.symmetric(
                              vertical: 18, horizontal: 14),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1F1F23),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xFF9B7DFF)
                                  : Colors.transparent,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                options[index]['icon'],
                                color: isSelected
                                    ? const Color(0xFFCBB2FF)
                                    : Colors.white,
                                size: 25,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  options[index]['text'],
                                  style: TextStyle(
                                    color: isSelected
                                        ? const Color(0xFFCBB2FF)
                                        : Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),

            // Divider
            Positioned(
              bottom: 100,
              left: 0,
              right: 0,
              child: Container(
                height: 1,
                color: const Color(0xFF2B2B2B),
              ),
            ),

            // Continue Button
            Positioned(
              bottom: 25,
              left: 20,
              right: 20,
              child: GestureDetector(
                onTap: selectedIndex == null
                    ? null
                    : () {
                  Navigator.pushNamed(context, '/finalOnboarding');
                },
                child: Opacity(
                  opacity: selectedIndex == null ? 0.45 : 1,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    decoration: BoxDecoration(
                      color: const Color(0xFF8B5CF6),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      "Continue",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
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
