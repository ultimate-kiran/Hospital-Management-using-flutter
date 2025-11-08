import 'dart:ui';
import 'package:flutter/material.dart';
//import 'package:google_fonts/google_fonts.dart';
import 'patient_form_page.dart'; // Where patient fills medical info

class PatientLoginPage extends StatefulWidget {
  const PatientLoginPage({super.key});

  @override
  State<PatientLoginPage> createState() => _PatientLoginPageState();
}

class _PatientLoginPageState extends State<PatientLoginPage> {
  bool isLogin = true;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void toggleMode() {
    setState(() {
      isLogin = !isLogin;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🖼️ Optional background image
          SizedBox.expand(
            child: Image.asset('assets/images/pexels-rdne-6129237.jpg', fit: BoxFit.cover),
          ),

          // 🌀 Blur overlay
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Container(
              color: Colors.black.withOpacity(0.4),
            ),
          ),

          // 🌟 Form UI
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 40),
                    Text(
                      isLogin ? "Welcome Back!" : "Register as Patient",
                      style: const TextStyle(
                        fontFamily: 'LobsterTwo',
                        fontSize: 36,
                        color: Color.fromARGB(255, 28, 5, 231),
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      isLogin ? "Login to continue" : "Create a new patient account",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Email Field
                    TextField(
                      controller: emailController,
                      decoration: InputDecoration(
                        hintText: "Email",
                        hintStyle: const TextStyle(fontFamily: 'Poppins'),
                        filled: true,
                        fillColor: const Color.fromARGB(255, 11, 7, 7).withOpacity(0.9),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                        prefixIcon: const Icon(Icons.mail),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Password Field
                    TextField(
                      controller: passwordController,
                      decoration: InputDecoration(
                        hintText: "Password",
                        hintStyle: const TextStyle(fontFamily: 'Poppins'),
                        filled: true,
                        fillColor: const Color.fromARGB(255, 18, 17, 17).withOpacity(0.9),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                        prefixIcon: const Icon(Icons.lock),
                      ),
                      obscureText: true,
                    ),
                    const SizedBox(height: 30),

                    // 🔘 Button
                    ElevatedButton(
                      onPressed: () {
                        // TODO: Auth logic here (Firebase auth)
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const PatientFormPage()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurpleAccent.shade100,
                        foregroundColor: Colors.deepPurple.shade900,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      child: Text(isLogin ? "Login" : "Register"),
                    ),

                    const SizedBox(height: 20),

                    // 🤝 Switch Auth Mode
                    TextButton(
                      onPressed: toggleMode,
                      child: Text(
                        isLogin
                            ? "Don't have an account? Register here"
                            : "Already registered? Login",
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}