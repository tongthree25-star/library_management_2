import 'dart:ui';
import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryTeal = Color(0xFF005B7A);
    const Color primaryYellow = Color(0xFFE6C21F);

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF1e3c72), Color(0xFF2a5298), Color(0xFF005B7A)],
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildHeader(),
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: _buildRegisterCard(context, primaryTeal, primaryYellow),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Reuse the Header and Field logic from Login or put in a separate file
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20),
      color: Colors.black.withOpacity(0.2),
      child: const Text("បង្កើតគណនីថ្មី\nCREATE NEW ACCOUNT",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
    );
  }

  Widget _buildRegisterCard(BuildContext context, Color teal, Color yellow) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(25),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.9)),
          child: Column(
            children: [
              const Text("Register", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF005B7A))),
              const SizedBox(height: 20),
              _buildSimpleField("Full Name"),
              _buildSimpleField("Email"),
              _buildSimpleField("Password", isPass: true),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity, height: 50,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(backgroundColor: yellow, foregroundColor: teal),
                  child: const Text("➔ REGISTER NOW", style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
              TextButton(onPressed: () => Navigator.pop(context), child: const Text("Back to Login", style: TextStyle(color: Colors.grey))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSimpleField(String hint, {bool isPass = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        obscureText: isPass,
        decoration: InputDecoration(
          hintText: hint,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}