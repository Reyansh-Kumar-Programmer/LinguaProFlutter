import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _usernameController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // 🔹 Combined top image + girl image
            Stack(
              alignment: Alignment.bottomCenter,
              clipBehavior: Clip.none,
              children: [
                // Background image
                Image.asset(
                  "assets/bg1.png",
                  width: double.infinity,
                  height: height * 0.55,
                  fit: BoxFit.cover,
                ),

                // Gradient overlay
                Container(
                  width: double.infinity,
                  height: height * 0.55,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color.fromARGB(0, 0, 0, 0),
                        Color.fromARGB(255, 0, 0, 0),
                      ],
                    ),
                  ),
                ),

                // Girl image - shifted upward
                Positioned(
                  bottom: -60, // controls how much it overlaps
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      // Girl image
                      Image.asset(
                        "assets/girlpic1.png",
                        width: width * 0.5,
                        height: height * 0.35,
                        fit: BoxFit.contain,
                      ),

                      // Bottom fade overlay
                      Container(
                        width: width * 0.5,
                        height: height * 0.10, // controls fade height
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Color(0xFF000000), // fade into black
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              ],
            ),

            const SizedBox(height: 80), // space after overlapping image

            // 🔹 Main content
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    "Lingua Pro",
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 35),

                  TextField(
                    controller: _usernameController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "Enter your username",
                      hintStyle: const TextStyle(color: Colors.grey),
                      filled: true,
                      fillColor: const Color(0xFF121212),
                      contentPadding:
                      const EdgeInsets.symmetric(vertical: 12, horizontal: 18),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50),
                        borderSide:
                        const BorderSide(color: Color(0xFF333333)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50),
                        borderSide:
                        const BorderSide(color: Color(0xFF555555)),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacementNamed(context, '/onboarding1');
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Ionicons.logo_google, color: Colors.black, size: 20),
                          SizedBox(width: 8),
                          Text(
                            "Continue with Google",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 35),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        "Privacy policy",
                        style:
                        TextStyle(color: Color(0xFFCCCCCC), fontSize: 13),
                      ),
                      SizedBox(width: 6),
                      Text("•",
                          style:
                          TextStyle(color: Color(0xFFCCCCCC), fontSize: 13)),
                      SizedBox(width: 6),
                      Text(
                        "Terms of service",
                        style:
                        TextStyle(color: Color(0xFFCCCCCC), fontSize: 13),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Powered by WellnessNXT",
                    style: TextStyle(
                      color: Color(0xFF888888),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
