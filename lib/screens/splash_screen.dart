import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../localization/language_provider.dart';
import 'onboarding_page.dart';
import 'auth/login_page.dart';




// dashboards
import 'mother/mother_dashboard.dart';
import 'doctor/doctor_dashboard.dart';
import 'ambulance/ambulance_dashboard.dart';
import 'hospital/hospital_dashboard.dart';
import 'family/family_dashboard.dart';
import 'midwife/midwife_dashboard.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _fade = Tween<double>(begin: 0, end: 1).animate(_controller);
    _controller.forward();

    _checkSession();
  }

  Future<void> _checkSession() async {
    final supabase = Supabase.instance.client;

    await Future.delayed(const Duration(seconds: 3)); // keep your splash delay

    final session = supabase.auth.currentSession;

    if (session == null) {
      // Not logged in → onboarding
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const OnboardingPage()),
      );
      return;
    }

    try {
      // Logged in → fetch profile
      final user = session.user;

      final profile = await supabase
          .from('profiles')
          .select()
          .eq('id', user.id)
          .single();

      final role = profile['role'];
      final fullName = profile['full_name'] ?? "User";

      _navigateToDashboard(role, fullName);
    } catch (e) {
      // If profile fetch fails → go to login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    }
  }

  void _navigateToDashboard(String role, String userName) {
    Widget page;

    switch (role) {
      case "Mother":
        page = MotherDashboard(userName: userName);
        break;
      case "Doctor":
        page = const DoctorDashboard();
        break;
      case "Ambulance":
        page = const AmbulanceDashboard();
        break;
      case "Hospital":
        page = const HospitalDashboard();
        break;
      case "Family/Friends":
        page = const FamilyDashboard();
        break;
      case "Midwife":
        page = const MidwifeDashboard();
        break;
      default:
        page = MotherDashboard(userName: userName);
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<LanguageProvider>(context).tr;

    return Scaffold(
      backgroundColor: const Color(0xFF0A1A2F),
      body: Center(
        child: FadeTransition(
          opacity: _fade,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                "assets/logo.png",
                width: 140,
              ),
              const SizedBox(height: 20),
              Text(
                tr("app_name"),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
