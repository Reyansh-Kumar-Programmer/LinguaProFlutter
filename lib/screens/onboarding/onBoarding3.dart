import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:flutter_tts/flutter_tts.dart';

class EnglishLevelScreen extends StatefulWidget {
  const EnglishLevelScreen({super.key});

  @override
  State<EnglishLevelScreen> createState() => _EnglishLevelScreenState();
}

class _EnglishLevelScreenState extends State<EnglishLevelScreen> {
  int? selectedIndex;
  final FlutterTts flutterTts = FlutterTts();

  final List<String> options = [
    "I can speak just a few words at a time.",
    "I can speak in broken sentences, but not complete ones.",
    "I can speak full sentences, but I make some grammar mistakes.",
    "I can speak fluently, but I’m not very confident.",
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
    await flutterTts.speak("How good is your English?");
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFF141316),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 25),

            // Top bar (Back + Progress)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 5),
                      child: LinearPercentIndicator(
                        percent: 0.6,
                        lineHeight: 6,
                        barRadius: const Radius.circular(10),
                        backgroundColor: const Color(0xFF2b2b2b),
                        progressColor: const Color(0xFFF2B237),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Character + Message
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
                      "How good is your \nEnglish?",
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

            const SizedBox(height: 35),

            // Options
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: List.generate(options.length, (index) {
                    final isSelected = selectedIndex == index;
                    return GestureDetector(
                      onTap: () {
                        setState(() => selectedIndex = index);
                      },
                      child: Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 14),
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1F1F23),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF9B7DFF)
                                : Colors.transparent,
                            width: 1.5,
                          ),
                        ),
                        child: Text(
                          options[index],
                          style: TextStyle(
                            color: isSelected
                                ? const Color(0xFFCBB2FF)
                                : Colors.white,
                            fontSize: 16.5,
                            fontWeight: FontWeight.w500,
                            height: 1.5,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),

            // Divider
            Container(
              width: double.infinity,
              height: 1,
              color: const Color(0xFF2B2B2B),
            ),

            // Continue Button
            Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 20).copyWith(top: 20, bottom: 25),
              child: GestureDetector(
                onTap: selectedIndex == null
                    ? null
                    : () {
                  Navigator.pushNamed(context, '/onboarding4');
                },
                child: Opacity(
                  opacity: selectedIndex == null ? 0.45 : 1,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF8B5CF6),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      "Continue",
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
            ),
          ],
        ),
      ),
    );
  }
}
