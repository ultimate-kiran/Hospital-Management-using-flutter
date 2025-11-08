import 'dart:ui';
import 'package:flutter/material.dart';
import 'doctor_login_page.dart';
import 'patient_login_page.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

class RoleSelectorPage extends StatefulWidget {
  const RoleSelectorPage({Key? key}) : super(key: key);

  @override
  State<RoleSelectorPage> createState() => _RoleSelectorPageState();
}

class _RoleSelectorPageState extends State<RoleSelectorPage> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🌄 Background Image
          SizedBox.expand(
            child: Image.asset(
              'assets/images/pexels-rdne-6129237.jpg',
              fit: BoxFit.cover,
            ),
          ),

          // 🌀 Blur Overlay
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
            child: Container(color: Colors.black.withOpacity(0.3)),
          ),

          // 🌟 Main UI with Fade In
          FadeTransition(
            opacity: _fadeAnimation,
            child: SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // ✨ Animated Title
                      Column(
                        children: [
                          const Icon(Icons.local_hospital_rounded, size: 70, color: Colors.white),
                          const SizedBox(height: 15),
                          AnimatedTextKit(
                            animatedTexts: [
                              TyperAnimatedText(
                                'CareConnect',
                                textStyle: const TextStyle(
                                  fontSize: 42,
                                  fontFamily: 'LobsterTwo',
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  shadows: [
                                    Shadow(blurRadius: 12, color: Colors.deepPurple, offset: Offset(0, 0)),
                                  ],
                                ),
                                speed: const Duration(milliseconds: 100),
                              ),
                            ],
                            totalRepeatCount: 1,
                            pause: const Duration(milliseconds: 100),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            "Your trusted hospital companion",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),

                      // 🧊 Glassmorphism Button Container
                      ClipRRect(
                        borderRadius: BorderRadius.circular(25),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all(color: Colors.white30),
                            ),
                            child: Column(
                              children: [
                                ElevatedButton.icon(
                                  icon: const Icon(Icons.person_outline),
                                  label: const Text("Login as Patient", style: TextStyle(fontFamily: 'Poppins')),
                                  onPressed: () {
                                    Navigator.push(context, MaterialPageRoute(builder: (_) => const PatientLoginPage()));
                                  },
                                  style: ElevatedButton.styleFrom(
                                    minimumSize: const Size(double.infinity, 50),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                    backgroundColor: Colors.white,
                                    foregroundColor: Colors.deepPurple,
                                    elevation: 8,
                                    shadowColor: Colors.deepPurpleAccent,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                ElevatedButton.icon(
                                  icon: const Icon(Icons.medical_services),
                                  label: const Text("Login as Doctor", style: TextStyle(fontFamily: 'Poppins')),
                                  onPressed: () {
                                    Navigator.push(context, MaterialPageRoute(builder: (_) => const DoctorLoginPage()));
                                  },
                                  style: ElevatedButton.styleFrom(
                                    minimumSize: const Size(double.infinity, 50),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                    backgroundColor: Colors.purpleAccent.shade100,
                                    foregroundColor: Colors.deepPurple.shade900,
                                    elevation: 8,
                                    shadowColor: Colors.purple,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // 📝 Footer
                      const Text(
                        "❤️ Designed with care",
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          color: Colors.white60,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}