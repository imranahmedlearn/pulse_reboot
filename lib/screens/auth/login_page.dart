import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
// go up TWO levels to reach lib/localization
import '../../localization/language_provider.dart';

// go up TWO levels to reach lib/widgets
import '../../widgets/language_selector.dart';

// signup is in the SAME folder (auth/)
import 'signup_page.dart';

// dashboards are in sibling folders to auth/
// so go UP one level, then into each folder
import '../mother/mother_dashboard.dart';
import '../doctor/doctor_dashboard.dart';
import '../ambulance/ambulance_dashboard.dart';
import '../hospital/hospital_dashboard.dart';
import '../family/family_dashboard.dart';
import '../midwife/midwife_dashboard.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  Future<void> loginUser() async {
    final supabase = Supabase.instance.client;
    final tr = Provider.of<LanguageProvider>(context, listen: false).tr;

    try {
      // 1. Login with Supabase Auth
      final response = await supabase.auth.signInWithPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      final user = response.user;
      if (user == null) {
        throw Exception("Login failed — no user returned.");
      }

      // 2. Fetch profile (role + name)
      final profile = await supabase
          .from('profiles')
          .select()
          .eq('id', user.id)
          .single();

      final role = profile['role'];
      final fullName = profile['full_name'] ?? "User";

      // 3. Navigate based on role
      _navigateToDashboard(context, role, fullName);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login failed: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<LanguageProvider>(context).tr;

    return Scaffold(
      backgroundColor: const Color(0xFF0A1A2F),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 360,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // BACK BUTTON
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.white,
                    size: 20,
                  ),
                ),

                const SizedBox(height: 10),

                const LanguageSelector(),
                const SizedBox(height: 20),

                Center(
                  child: Text(
                    tr("login"),
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                _inputField(tr("email"), controller: emailController),
                const SizedBox(height: 16),

                _inputField(
                  tr("password"),
                  controller: passwordController,
                  obscure: true,
                ),

                const SizedBox(height: 30),

                // LOGIN BUTTON
                GestureDetector(
                  onTap: loginUser,
                  child: _loginButton(tr("login")),
                ),

                const SizedBox(height: 20),

                // FORGOT PASSWORD
                Center(
                  child: Text(
                    tr("forgot_password"),
                    style: const TextStyle(
                      color: Colors.white70,
                      decoration: TextDecoration.underline,
                      shadows: [
                        Shadow(
                          color: Colors.black26,
                          blurRadius: 1,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // CREATE ACCOUNT
                Center(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SignupPage(),
                        ),
                      );
                    },
                    child: Text(
                      tr("create_account"),
                      style: const TextStyle(
                        color: Colors.white,
                        decoration: TextDecoration.underline,
                        shadows: [
                          Shadow(
                            color: Colors.black26,
                            blurRadius: 1,
                          ),
                        ],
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

  // ROUTING BASED ON ROLE + PASS NAME
  void _navigateToDashboard(
      BuildContext context, String role, String userName) {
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

  // INPUT FIELD
  Widget _inputField(
    String label, {
    required TextEditingController controller,
    bool obscure = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.white38),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  // LOGIN BUTTON
  Widget _loginButton(String text) {
    return Container(
      height: 48,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF2196F3),
            Color(0xFF0D47A1),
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
