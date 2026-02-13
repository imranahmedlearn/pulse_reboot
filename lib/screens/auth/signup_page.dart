import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../localization/language_provider.dart';
import '../../widgets/language_selector.dart';
import '../auth/login_page.dart';




class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  String selectedRole = "";
  bool agreed = false;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // ⭐ SIGNUP FUNCTION ⭐
  Future<void> signUpUser() async {
    final supabase = Supabase.instance.client;
    final tr = Provider.of<LanguageProvider>(context, listen: false).tr;

    if (selectedRole.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(tr("choose_role"))),
      );
      return;
    }

    if (!agreed) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(tr("agree_terms"))),
      );
      return;
    }

    if (passwordController.text.trim() !=
        confirmPasswordController.text.trim()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Passwords do not match")),
      );
      return;
    }

    try {
      // 1. Create user in Supabase Auth
      final response = await supabase.auth.signUp(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      final user = response.user;
      if (user == null) {
        throw Exception("Signup failed — no user returned.");
      }

      // 2. Insert profile row with role
      await supabase.from('profiles').insert({
        'id': user.id,
        'full_name': nameController.text.trim(),
        'role': selectedRole,
      });

      // 3. Navigate to login page
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Signup failed: $e")),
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
                    tr("signup"),
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                _inputField(tr("full_name"), controller: nameController),
                const SizedBox(height: 16),

                _inputField(tr("email"), controller: emailController),
                const SizedBox(height: 16),

                _inputField(
                  tr("password"),
                  controller: passwordController,
                  obscure: true,
                ),
                const SizedBox(height: 16),

                _inputField(
                  tr("confirm_password"),
                  controller: confirmPasswordController,
                  obscure: true,
                ),

                const SizedBox(height: 30),

                Text(
                  tr("choose_role"),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 16),

                _roleButton(tr("mother"), "Mother"),
                _roleButton(tr("doctor"), "Doctor"),
                _roleButton(tr("ambulance"), "Ambulance"),
                _roleButton(tr("hospital"), "Hospital"),
                _roleButton(tr("family_friends"), "Family/Friends"),
                _roleButton(tr("midwife"), "Midwife"),

                const SizedBox(height: 20),

                Row(
                  children: [
                    Checkbox(
                      value: agreed,
                      onChanged: (v) {
                        setState(() => agreed = v!);
                      },
                      side: const BorderSide(color: Colors.white70),
                      checkColor: Colors.white,
                      activeColor: Colors.blue,
                    ),
                    Expanded(
                      child: Text(
                        tr("agree_terms"),
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                GestureDetector(
                  onTap: signUpUser, // ⭐ CALL SIGNUP FUNCTION ⭐
                  child: _signupButton(tr("signup")),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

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

  Widget _roleButton(String title, String roleValue) {
    final isSelected = selectedRole == roleValue;

    return GestureDetector(
      onTap: () {
        setState(() => selectedRole = roleValue);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        height: 48,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: const LinearGradient(
            colors: [
              Color(0xFF2196F3),
              Color(0xFF0D47A1),
            ],
          ),
          border: isSelected
              ? Border.all(color: Colors.white, width: 2)
              : Border.all(color: Colors.transparent),
        ),
        child: Center(
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _signupButton(String text) {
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
