import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:ionicons/ionicons.dart';
import 'package:linguaproapp/screens/core/LanguageSelection.dart';

class TranslateScreen extends StatefulWidget {
  const TranslateScreen({super.key});

  @override
  State<TranslateScreen> createState() => _TranslateScreenState();
}

class _TranslateScreenState extends State<TranslateScreen> {
  String fromLang = "English";
  String toLang = "Hindi";

  final TextEditingController _textController = TextEditingController();
  String translatedText = "Translation will appear here.";
  bool isLoading = false;

  Future<void> _translateText() async {
    if (_textController.text.trim().isEmpty) return;

    setState(() => isLoading = true);

    try {
      final url = Uri.parse("https://api.openai.com/v1/chat/completions");
      

      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${dotenv.env['OPENAI_API_KEY']}", // 🔹 Replace with your key
        },
        body: jsonEncode({
          "model": "gpt-5-nano", // ✅ use GPT model (gpt-4 or gpt-5 if available)
          "messages": [
            {
              "role": "system",
              "content":
              "You are a helpful translation assistant. Translate text accurately."
            },
            {
              "role": "user",
              "content":
              "Translate this text from $fromLang to $toLang: ${_textController.text.trim()}"
            }
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print(data);
        final translation = data["choices"][0]["message"]["content"];
        setState(() => translatedText = translation);
      } else {
        setState(() => translatedText = "Translation failed. Try again.");
      }
    } catch (e) {
      setState(() => translatedText = "Error: $e");
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final textScale = width / 360;
    final sizeScale = height / 800;

    const purple = Color(0xFF9B5DE5);
    const bgStart = Color(0xFF000000);
    const bgEnd = Color(0xFF111111);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [bgStart, bgEnd],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(
                    horizontal: 25 * sizeScale,
                    vertical: 20 * sizeScale,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // 🔹 Top Language Selector Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () async {
                              final selected = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                  const LanguageSelectionPage(type: 'from'),
                                ),
                              );
                              if (selected != null && selected is String) {
                                setState(() => fromLang = selected);
                              }
                            },
                            child: _langButton(fromLang, textScale),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                final temp = fromLang;
                                fromLang = toLang;
                                toLang = temp;
                              });
                            },
                            child: Container(
                              width: 50 * sizeScale,
                              height: 50 * sizeScale,
                              decoration: BoxDecoration(
                                color: purple.withOpacity(0.95),
                                borderRadius:
                                BorderRadius.circular(14 * sizeScale),
                              ),
                              child: Icon(Ionicons.swap_horizontal,
                                  color: Colors.white, size: 22 * textScale),
                            ),
                          ),
                          GestureDetector(
                            onTap: () async {
                              final selected = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                  const LanguageSelectionPage(type: 'to'),
                                ),
                              );
                              if (selected != null && selected is String) {
                                setState(() => toLang = selected);
                              }
                            },
                            child: _langButton(toLang, textScale),
                          ),
                        ],
                      ),

                      SizedBox(height: 24 * sizeScale),

                      // 🔹 Input Box with Tick Button
                      Stack(
                        children: [
                          Container(
                            padding: EdgeInsets.only(
                              top: 5 * sizeScale,
                              bottom: 50 * sizeScale,
                              left: 16 * sizeScale,
                              right: 16 * sizeScale,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0b0b0b),
                              border: Border.all(
                                color: purple.withOpacity(0.22),
                                width: 1.6,
                              ),
                              borderRadius:
                              BorderRadius.circular(16 * sizeScale),
                            ),
                            child: TextField(
                              controller: _textController,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17 * textScale,
                                height: 1.4,
                              ),
                              decoration: InputDecoration(
                                hintText: "Enter text",
                                hintStyle: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 17 * textScale,
                                ),
                                border: InputBorder.none,
                              ),
                              keyboardType: TextInputType.multiline,
                              maxLines: 6,
                            ),
                          ),

                          // ✅ Purple tick button at bottom-right
                          Positioned(
                            bottom: 12 * sizeScale,
                            right: 14 * sizeScale,
                            child: GestureDetector(
                              onTap: _translateText,
                              child: Container(
                                width: 40 * sizeScale,
                                height: 40 * sizeScale,
                                decoration: BoxDecoration(
                                  color: purple,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: isLoading
                                    ? const Center(
                                  child: SizedBox(
                                    height: 18,
                                    width: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  ),
                                )
                                    : Icon(
                                  Ionicons.checkmark,
                                  color: Colors.white,
                                  size: 22 * textScale,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 22 * sizeScale),

                      // 🔹 Output Card
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(16 * sizeScale),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.03),
                          borderRadius: BorderRadius.circular(16 * sizeScale),
                          border: Border.all(
                            color: purple.withOpacity(0.12),
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              toLang,
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 15 * textScale,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 5 * sizeScale),
                            Text(
                              translatedText,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17 * textScale,
                                height: 1.5,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 16 * sizeScale),

                      // 🔹 Helper Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _helperButton(Icons.volume_up, "Listen", textScale,
                              sizeScale),
                          _helperButton(Icons.format_list_bulleted, "Examples",
                              textScale, sizeScale),
                          _helperButton(Icons.star_border, "Save", textScale,
                              sizeScale),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // 🔹 Bottom mic + camera
              Padding(
                padding: EdgeInsets.only(
                    bottom: 24 * sizeScale,
                    left: 24 * sizeScale,
                    right: 24 * sizeScale),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _circleButton(Icons.image_outlined, sizeScale, textScale),
                    Container(
                      width: 80 * sizeScale,
                      height: 80 * sizeScale,
                      decoration: BoxDecoration(
                        color: purple,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: purple.withOpacity(0.45),
                            blurRadius: 18 * sizeScale,
                            spreadRadius: 1.5,
                          ),
                        ],
                      ),
                      child: Icon(Icons.mic,
                          color: Colors.black, size: 28 * textScale),
                    ),
                    _circleButton(Icons.camera_alt_outlined, sizeScale, textScale),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔸 Reusable Widgets
  Widget _langButton(String text, double textScale) => Container(
    padding: EdgeInsets.symmetric(
      vertical: 12 * textScale,
      horizontal: 20 * textScale,
    ),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.04),
      borderRadius: BorderRadius.circular(14 * textScale),
      border: Border.all(
        color: Colors.white.withOpacity(0.07),
        width: 1.3,
      ),
    ),
    child: Row(
      children: [
        Text(
          text,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16 * textScale,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(width: 8 * textScale),
        const Icon(Icons.expand_more, color: Colors.grey, size: 18),
      ],
    ),
  );

  Widget _helperButton(
      IconData icon, String label, double textScale, double sizeScale) =>
      Container(
        padding: EdgeInsets.symmetric(
            vertical: 10 * sizeScale, horizontal: 14 * sizeScale),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.03),
          borderRadius: BorderRadius.circular(14 * sizeScale),
          border: Border.all(
            color: Colors.white.withOpacity(0.06),
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey, size: 22 * textScale),
            SizedBox(width: 6 * sizeScale),
            Text(
              label,
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14 * textScale,
              ),
            ),
          ],
        ),
      );

  Widget _circleButton(IconData icon, double sizeScale, double textScale) =>
      Container(
        width: 60 * sizeScale,
        height: 60 * sizeScale,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.04),
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withOpacity(0.08),
            width: 1.4,
          ),
        ),
        child: Icon(icon, color: Colors.grey, size: 28 * textScale),
      );
}
