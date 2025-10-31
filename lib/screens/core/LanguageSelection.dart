import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';

class LanguageSelectionPage extends StatefulWidget {
  final String? type; // "from" or "to"
  const LanguageSelectionPage({super.key, this.type});

  @override
  State<LanguageSelectionPage> createState() => _LanguageSelectionPageState();
}

class _LanguageSelectionPageState extends State<LanguageSelectionPage> {
  final TextEditingController _searchController = TextEditingController();
  String searchQuery = '';
  String? selectedLang;

  final List<Map<String, String>> languages = [
    {"name": "English", "flag": "🇬🇧"},
    {"name": "Hindi", "flag": "🇮🇳"},
    {"name": "French", "flag": "🇫🇷"},
    {"name": "Spanish", "flag": "🇪🇸"},
    {"name": "German", "flag": "🇩🇪"},
    {"name": "Japanese", "flag": "🇯🇵"},
    {"name": "Chinese", "flag": "🇨🇳"},
    {"name": "Korean", "flag": "🇰🇷"},
    {"name": "Italian", "flag": "🇮🇹"},
    {"name": "Russian", "flag": "🇷🇺"},
    {"name": "Arabic", "flag": "🇸🇦"},
    {"name": "Portuguese", "flag": "🇵🇹"},
    {"name": "Bengali", "flag": "🇧🇩"},
    {"name": "Turkish", "flag": "🇹🇷"},
    {"name": "Urdu", "flag": "🇵🇰"},
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = languages
        .where((lang) =>
        lang['name']!.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF000000), Color(0xFF1a1a1d)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),

                    // 🔹 Header
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(
                            Ionicons.arrow_back,
                            color: Colors.white,
                            size: 26,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          "Pick Your ${widget.type == 'from' ? 'Source' : 'Target'} Language",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 21,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    // 🔹 Search Box
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.05),
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 5),
                      child: Row(
                        children: [
                          const Icon(
                            Ionicons.search,
                            color: Colors.grey,
                            size: 30,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              onChanged: (val) => setState(() {
                                searchQuery = val;
                              }),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                              ),
                              decoration: const InputDecoration(
                                hintText: "Search language...",
                                hintStyle: TextStyle(color: Colors.grey, fontSize: 20, ),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // 🔹 List of Languages
                    Expanded(
                      child: ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final lang = filtered[index];
                          final isSelected = selectedLang == lang['name'];

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedLang = lang['name'];
                              });
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 14),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFF9B5DE5).withOpacity(0.18)
                                    : const Color(0xFF111111),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isSelected
                                      ? const Color(0xFF9B5DE5)
                                      : Colors.white.withOpacity(0.05),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        lang['flag']!,
                                        style: const TextStyle(fontSize: 22),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        lang['name']!,
                                        style: TextStyle(
                                          color: isSelected
                                              ? const Color(0xFFD6A6FF)
                                              : Colors.white,
                                          fontSize: 20,
                                          fontWeight: isSelected
                                              ? FontWeight.w500
                                              : FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                  if (isSelected)
                                    const Icon(
                                      Ionicons.checkmark_circle,
                                      color: Color(0xFFB388FF),
                                      size: 22,
                                    ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 90),
                  ],
                ),

                // 🔹 Continue Button
                Positioned(
                  bottom: 30,
                  left: 0,
                  right: 0,
                  child: Opacity(
                    opacity: selectedLang == null ? 0.7 : 1.0,
                    child: GestureDetector(
                      onTap: selectedLang == null
                          ? null
                          : () {
                        Navigator.pop(context, selectedLang);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            colors: selectedLang == null
                                ? [Colors.grey.shade900, Colors.grey.shade900]
                                : const [Color(0xFF9B5DE5), Color(0xFFB388FF)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        alignment: Alignment.center,
                        child: const Text(
                          "Continue",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
