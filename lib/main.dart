import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:linguaproapp/screens/core/LanguageSelection.dart';
import 'package:linguaproapp/screens/core/Translator.dart';
import 'package:linguaproapp/screens/onboarding/finalOnboarding.dart';
import 'package:linguaproapp/screens/onboarding/onBoarding1.dart';
import 'package:linguaproapp/screens/onboarding/onBoarding2.dart';
import 'package:linguaproapp/screens/onboarding/onBoarding3.dart';
import 'package:linguaproapp/screens/onboarding/onBoarding4.dart';
import 'package:linguaproapp/screens/splashScreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lingua Pro',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),

      // ✅ Define your routes here
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding1': (context) => const LanguageSelectionScreen(),
        '/onboarding2': (context) => const Onboarding1(),
        '/onboarding3': (context) => const EnglishLevelScreen(),
        '/onboarding4': (context) => const EnglishGoalScreen(),
        '/finalOnboarding': (context) => const FinalOnBoarding(),
        '/TranslatorScreen': (context) => const TranslateScreen(),
        '/LanguageSelection': (context) => const LanguageSelectionPage(),
      },

      initialRoute: '/',
    );
  }
}
