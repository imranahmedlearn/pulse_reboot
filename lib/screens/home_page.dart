import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../localization/language_provider.dart';
import '../widgets/language_selector.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<LanguageProvider>(context).tr;

    return Scaffold(
      backgroundColor: const Color(0xFF0A1A2F),
      body: Center(
        child: Container(
          width: 360,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // LANGUAGE SELECTOR
              const LanguageSelector(),
              const SizedBox(height: 20),

              // LOGO
              Image.asset(
                "assets/logo.png",
                width: 120,
              ),
              const SizedBox(height: 20),

              // GREETING
              Text(
                tr("greeting"),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              // TAGLINE
              Text(
                tr("tagline"),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 30),

              // CONTINUE BUTTON
              _button(tr("continue")),
              const SizedBox(height: 12),

              // LOGOUT BUTTON
              _button(tr("logout"), red: true),
            ],
          ),
        ),
      ),
    );
  }

  Widget _button(String text, {bool red = false}) {
    return Container(
      height: 48,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: red
            ? const LinearGradient(
                colors: [Colors.redAccent, Colors.red],
              )
            : const LinearGradient(
                colors: [
                  Color(0xFFff7eb3),
                  Color(0xFFff758c),
                ],
              ),
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
