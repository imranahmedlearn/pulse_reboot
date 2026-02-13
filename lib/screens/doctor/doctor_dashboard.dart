import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../localization/language_provider.dart';
import '../../widgets/language_selector.dart';
import '../auth/login_page.dart';


class DoctorDashboard extends StatefulWidget {
  const DoctorDashboard({super.key});

  @override
  State<DoctorDashboard> createState() => _DoctorDashboardState();
}

class _DoctorDashboardState extends State<DoctorDashboard> {
  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  // ⭐ PROTECT DASHBOARD
  void _checkAuth() {
    final session = Supabase.instance.client.auth.currentSession;

    if (session == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const LoginPage()),
          (route) => false,
        );
      });
    }
  }

  // ⭐ LOGOUT FUNCTION
  Future<void> _logout() async {
    await Supabase.instance.client.auth.signOut();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<LanguageProvider>(context).tr;

    return Scaffold(
      backgroundColor: const Color(0xFF0A1A2F),

      // ⭐ LOGOUT BUTTON ADDED HERE
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: _logout,
          ),
        ],
      ),

      body: Stack(
        children: [
          // WATERMARK LOGO
          Positioned.fill(
            child: IgnorePointer(
              child: Opacity(
                opacity: 0.06,
                child: Center(
                  child: Image.asset(
                    "assets/logo.png",
                    width: 260,
                  ),
                ),
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // TOP ROW: LANGUAGE + SETTINGS
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const LanguageSelector(),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.settings,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Text(
                    "Doctor Dashboard",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    "Overview of your patients, alerts, consultations, and tools.",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // SECTION: CORE PATIENT MANAGEMENT
                  _sectionTitle("Patient Management"),
                  const SizedBox(height: 8),

                  _featureCard(
                    icon: Icons.dashboard_outlined,
                    title: "Patient Dashboard",
                    description:
                        "Overview of all patients, recent alerts, and appointments.",
                    buttonText: "Open patient dashboard",
                    onTap: () {},
                  ),
                  _featureCard(
                    icon: Icons.qr_code_scanner_outlined,
                    title: "QR Scanner",
                    description:
                        "Scan patient QR codes for instant emergency access.",
                    buttonText: "Open QR scanner",
                    onTap: () {},
                  ),
                  _featureCard(
                    icon: Icons.folder_shared_outlined,
                    title: "Patient Records",
                    description:
                        "Full patient medical history, consultations, and tests.",
                    buttonText: "View patient records",
                    onTap: () {},
                  ),

                  const SizedBox(height: 16),

                  // SECTION: COMMUNICATION & PRESCRIPTIONS
                  _sectionTitle("Communication & Prescriptions"),
                  const SizedBox(height: 8),

                  _featureCard(
                    icon: Icons.chat_bubble_outline,
                    title: "Messaging",
                    description:
                        "Secure messaging with patients for follow-ups and questions.",
                    buttonText: "Open messaging",
                    onTap: () {},
                  ),
                  _featureCard(
                    icon: Icons.medication_outlined,
                    title: "Send Prescriptions",
                    description:
                        "Send medication prescriptions directly to patients.",
                    buttonText: "Create prescription",
                    onTap: () {},
                  ),
                  _featureCard(
                    icon: Icons.menu_book_outlined,
                    title: "Assign Education",
                    description:
                        "Assign educational materials and resources to patients.",
                    buttonText: "Assign education",
                    onTap: () {},
                  ),

                  const SizedBox(height: 16),

                  // SECTION: AI TOOLS
                  _sectionTitle("AI Tools"),
                  const SizedBox(height: 8),

                  _featureCard(
                    icon: Icons.psychology_outlined,
                    title: "AI Symptom Triage",
                    description:
                        "AI-powered symptom analysis and priority assignment.",
                    buttonText: "Open AI triage",
                    badgeText: "Premium",
                    onTap: () {},
                  ),
                  _featureCard(
                    icon: Icons.schedule_outlined,
                    title: "AI Appointment Scheduler",
                    description:
                        "Smart scheduling based on urgency and availability.",
                    buttonText: "Open scheduler",
                    badgeText: "Premium",
                    onTap: () {},
                  ),

                  const SizedBox(height: 16),

                  // SECTION: ANALYTICS
                  _sectionTitle("Analytics & Insights"),
                  const SizedBox(height: 8),

                  _featureCard(
                    icon: Icons.analytics_outlined,
                    title: "Analytics Dashboard",
                    description:
                        "Patient outcomes, trends, and population health metrics.",
                    buttonText: "Open analytics",
                    badgeText: "B2B",
                    onTap: () {},
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white70,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _featureCard({
    required IconData icon,
    required String title,
    required String description,
    required String buttonText,
    required VoidCallback onTap,
    String? badgeText,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF2196F3).withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: const Color(0xFF90CAF9),
                  size: 22,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (badgeText != null)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.amber.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.amber),
                  ),
                  child: Text(
                    badgeText,
                    style: const TextStyle(
                      color: Colors.amber,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                backgroundColor: const Color(0xFF2196F3),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: onTap,
              child: Text(
                buttonText,
                style: const TextStyle(fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
