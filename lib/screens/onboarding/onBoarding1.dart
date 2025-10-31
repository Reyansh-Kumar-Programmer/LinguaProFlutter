import 'package:flutter/material.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  String selectedLanguage = "hi";

  final Map<String, String> chooseTranslations = {
    "hi": "चुनें",
    "mr": "निवडा",
    "bn": "নির্বাচন করুন",
    "gu": "પસંદ કરો",
    "pa": "ਚੁਣੋ",
    "ur": "چنیں",
    "ta": "தேர்ந்தெடு",
    "te": "ఎంచుకోండి",
    "ml": "തിരഞ്ഞെടുക്കുക",
    "kn": "ತೇರಿಸಿ",
    "as": "নিৰ্বাচন কৰক",
    "en": "Choose",
    "zh": "选择",
    "pt": "Escolher",
    "es": "Elegir",
    "fr": "Choisir",
    "de": "Wählen",
    "it": "Scegliere",
    "ja": "選択",
    "ko": "선택",
    "tr": "Seç",
    "ru": "Выбрать",
    "ar": "اختر",
  };

  final List<Map<String, String>> languages = [
    {"name": "हिंदी (Hindi)", "code": "hi"},
    {"name": "मराठी (Marathi)", "code": "mr"},
    {"name": "বাংলা (Bengali)", "code": "bn"},
    {"name": "ગુજરાતી (Gujarati)", "code": "gu"},
    {"name": "ਪੰਜਾਬੀ (Punjabi)", "code": "pa"},
    {"name": "اردو (Urdu)", "code": "ur"},
    {"name": "தமிழ் (Tamil)", "code": "ta"},
    {"name": "తెలుగు (Telugu)", "code": "te"},
    {"name": "മലയാളം (Malayalam)", "code": "ml"},
    {"name": "ಕನ್ನಡ (Kannada)", "code": "kn"},
    {"name": "অসমীয়া (Assamese)", "code": "as"},
    {"name": "English", "code": "en"},
    {"name": "中文 (Chinese)", "code": "zh"},
    {"name": "Português (Portuguese)", "code": "pt"},
    {"name": "Español (Spanish)", "code": "es"},
    {"name": "Français (French)", "code": "fr"},
    {"name": "Deutsch (German)", "code": "de"},
    {"name": "Italiano (Italian)", "code": "it"},
    {"name": "日本語 (Japanese)", "code": "ja"},
    {"name": "한국어 (Korean)", "code": "ko"},
    {"name": "Türkçe (Turkish)", "code": "tr"},
    {"name": "Русский (Russian)", "code": "ru"},
  ];

  void handleChoose() {
    final selected =
    languages.firstWhere((lang) => lang['code'] == selectedLanguage);
    debugPrint("Selected language: $selected");
    Navigator.pushNamed(context, "/onboarding2");
  }

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF8A2BE2);

    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFF0E0E0E),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.only(top: 30, bottom: 20),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: purple,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Text(
                            "Aअ",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          "Help us know your preferred Language",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.w600,
                            height: 1.3,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                    Positioned(
                      right: 0,
                      top: 0,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, "/onboarding2");
                        },
                        child: Text(
                          "Skip",
                          style: TextStyle(color: Colors.grey, fontSize: 18),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Language List
              Expanded(
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.only(bottom: 20),
                  itemCount: languages.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: 70,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                  ),
                  itemBuilder: (context, index) {
                    final item = languages[index];
                    final isSelected = selectedLanguage == item['code'];

                    return GestureDetector(
                      onTap: () => setState(() {
                        selectedLanguage = item['code']!;
                      }),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 16),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF2E0F48)
                              : const Color(0xFF1A1A1A),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isSelected
                                ? purple
                                : const Color(0xFF2A2A2A),
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isSelected
                                      ? purple
                                      : const Color(0xFF555555),
                                  width: 2,
                                ),
                              ),
                              child: isSelected
                                  ? Center(
                                child: Container(
                                  width: 10,
                                  height: 10,
                                  decoration: const BoxDecoration(
                                    color: purple,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              )
                                  : null,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                item['name']!,
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : const Color(0xFFCCCCCC),
                                  fontSize: isSelected ? 16 : 15,
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Footer Choose Button
              Padding(
                padding: const EdgeInsets.only(bottom: 30),
                child: GestureDetector(
                  onTap: handleChoose,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: purple,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      "Choose / ${chooseTranslations[selectedLanguage] ?? 'Select'}",
                      style: const TextStyle(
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
      ),
    );
  }
}
