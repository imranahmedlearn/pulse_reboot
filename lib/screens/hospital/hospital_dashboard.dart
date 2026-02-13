import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../localization/language_provider.dart';
import '../../widgets/language_selector.dart';
import '../auth/login_page.dart';


class HospitalDashboard extends StatefulWidget {
  const HospitalDashboard({super.key});

  @override
  State<HospitalDashboard> createState() => _HospitalDashboardState();
}

class _HospitalDashboardState extends State<HospitalDashboard> {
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
                  // TOP ROW
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const LanguageSelector(),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.settings, color: Colors.white70),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Text(
                    "Hospital Dashboard",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    "Hospital-wide patient management, collaboration, and clinical tools.",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // SECTION: PATIENT MANAGEMENT
                  _sectionTitle("Patient Management"),
                  const SizedBox(height: 8),

                  _featureCard(
                    icon: Icons.dashboard_customize_outlined,
                    title: "Patient Dashboard",
                    description:
                        "Hospital-wide patient management with alerts and activity.",
                    buttonText: "Open patient dashboard",
                    onTap: () {},
                  ),
                  _featureCard(
                    icon: Icons.qr_code_scanner_outlined,
                    title: "QR Scanner",
                    description:
                        "Fast patient identification using emergency QR codes.",
                    buttonText: "Open QR scanner",
                    onTap: () {},
                  ),

                  const SizedBox(height: 16),

                  // SECTION: COLLABORATION
                  _sectionTitle("Care Team Collaboration"),
                  const SizedBox(height: 8),

                  _featureCard(
                    icon: Icons.groups_2_outlined,
                    title: "Care Team Collaboration",
                    description:
                        "Coordinate with doctors, midwives, nurses, and specialists.",
                    buttonText: "Open collaboration",
                    onTap: () {},
                  ),

                  const SizedBox(height: 16),

                  // SECTION: MEDICAL IMAGING
                  _sectionTitle("Medical Imaging"),
                  const SizedBox(height: 8),

                  _featureCard(
                    icon: Icons.image_search_outlined,
                    title: "Patient Medical Images",
                    description:
                        "View ultrasounds, X-rays, MRIs, and uploaded symptom photos.",
                    buttonText: "Open medical images",
                    onTap: () {},
                  ),

                  const SizedBox(height: 16),

                  // SECTION: PREMIUM
                  _sectionTitle("Premium Tools"),
                  const SizedBox(height: 8),

                  _featureCard(
                    icon: Icons.monitor_heart_outlined,
                    title: "Smart Activity Monitor",
                    description:
                        "Track patient activity levels during hospital stay.",
                    buttonText: "Open activity monitor",
                    badgeText: "Premium",
                    onTap: () {},
                  ),

                  const SizedBox(height: 16),

                  // SECTION: CARE PATHWAYS
                  _sectionTitle("Care Pathways"),
                  const SizedBox(height: 8),

                  _featureCard(
                    icon: Icons.route_outlined,
                    title: "Care Pathways",
                    description:
                        "Standardized treatment protocols and clinical workflows.",
                    buttonText: "Open care pathways",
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
                  color: Colors.tealAccent.withOpacity(0.25),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: Colors.tealAccent,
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
                backgroundColor: Colors.tealAccent.shade700,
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
