import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../localization/language_provider.dart';
import '../../widgets/language_selector.dart';
import '../auth/login_page.dart';


class MotherDashboard extends StatefulWidget {
  final String userName;

  const MotherDashboard({
    super.key,
    required this.userName,
  });

  @override
  State<MotherDashboard> createState() => _MotherDashboardState();
}

class _MotherDashboardState extends State<MotherDashboard> {
  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  // ⭐ PROTECT DASHBOARD
  void _checkAuth() {
    final session = Supabase.instance.client.auth.currentSession;

    if (session == null) {
      // Not logged in → redirect to LoginPage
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
                    "Mother Dashboard",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "Good Evening, ${widget.userName}! Here is your dashboard, where you can manage everything to track and monitor your journey.",
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // OVERVIEW & CORE
                  _sectionTitle("Overview & Core"),
                  const SizedBox(height: 8),
                  _featureCard(
                    icon: Icons.dashboard_outlined,
                    title: "Dashboard Overview",
                    description:
                        "See your key health trends, surveys, and goals in one place.",
                    buttonText: "Open dashboard",
                    onTap: () {},
                  ),
                  _featureCard(
                    icon: Icons.flag_outlined,
                    title: "Secure Recovery Goals",
                    description:
                        "Set and track your recovery and wellness goals over time.",
                    buttonText: "View goals",
                    onTap: () {},
                  ),
                  _featureCard(
                    icon: Icons.history_outlined,
                    title: "Complete Recovery History",
                    description:
                        "Review your recovery milestones, timing, and progress.",
                    buttonText: "View history",
                    onTap: () {},
                  ),

                  const SizedBox(height: 16),

                  // HEALTH TRACKING
                  _sectionTitle("Health Tracking"),
                  const SizedBox(height: 8),
                  _featureCard(
                    icon: Icons.monitor_weight_outlined,
                    title: "Secure Weight Insights",
                    description:
                        "Track your weight changes securely and periodically.",
                    buttonText: "Track weight",
                    onTap: () {},
                  ),
                  _featureCard(
                    icon: Icons.self_improvement_outlined,
                    title: "Secure Stress Monitor",
                    description:
                        "Log and monitor your stress levels and triggers.",
                    buttonText: "Track stress",
                    onTap: () {},
                  ),
                  _featureCard(
                    icon: Icons.sick_outlined,
                    title: "Secure Symptom Logger",
                    description:
                        "Log symptoms, track duration, and monitor changes.",
                    buttonText: "Log symptoms",
                    onTap: () {},
                  ),
                  _featureCard(
                    icon: Icons.pregnant_woman_outlined,
                    title: "Pregnancy Journey",
                    description:
                        "Follow your pregnancy development and key milestones.",
                    buttonText: "View journey",
                    onTap: () {},
                  ),

                  const SizedBox(height: 16),

                  // CARE & MEDICAL
                  _sectionTitle("Care & Medical"),
                  const SizedBox(height: 8),
                  _featureCard(
                    icon: Icons.badge_outlined,
                    title: "Demographics",
                    description:
                        "Store your demographic details securely in one place.",
                    buttonText: "Edit demographics",
                    onTap: () {},
                  ),
                  _featureCard(
                    icon: Icons.group_outlined,
                    title: "Current Care Team",
                    description:
                        "Keep track of your healthcare providers and emergency contacts.",
                    buttonText: "View care team",
                    onTap: () {},
                  ),
                  _featureCard(
                    icon: Icons.assignment_outlined,
                    title: "Medical Diagnosis",
                    description:
                        "Document diagnoses, symptoms, and past medical concerns.",
                    buttonText: "View records",
                    onTap: () {},
                  ),
                  _featureCard(
                    icon: Icons.schedule_outlined,
                    title: "Secure Care Schedule",
                    description:
                        "Track appointments, tests, visits, and reminders.",
                    buttonText: "View schedule",
                    onTap: () {},
                  ),
                  _featureCard(
                    icon: Icons.folder_shared_outlined,
                    title: "My Bank of Records",
                    description:
                        "Securely store medical records, imaging, and conditions.",
                    buttonText: "Open records",
                    onTap: () {},
                  ),

                  const SizedBox(height: 16),

                  // SURVEYS & ASSESSMENTS
                  _sectionTitle("Surveys & Assessments"),
                  const SizedBox(height: 8),
                  _featureCard(
                    icon: Icons.psychology_outlined,
                    title: "Trauma Survey Access",
                    description:
                        "Access trauma surveys and track your history over time.",
                    buttonText: "Open trauma survey",
                    onTap: () {},
                  ),
                  _featureCard(
                    icon: Icons.favorite_border,
                    title: "Wellbeing Survey",
                    description:
                        "Complete wellbeing surveys to monitor your mental health.",
                    buttonText: "Start survey",
                    onTap: () {},
                  ),
                  _featureCard(
                    icon: Icons.extension_outlined,
                    title: "Access Specific Components",
                    description:
                        "Access specific components, tools, and targeted surveys.",
                    buttonText: "View components",
                    onTap: () {},
                  ),

                  const SizedBox(height: 16),

                  // SUPPORT & COMMUNITY
                  _sectionTitle("Support & Community"),
                  const SizedBox(height: 8),
                  _featureCard(
                    icon: Icons.group_work_outlined,
                    title: "Community Support Groups",
                    description:
                        "Find and connect with community support groups.",
                    buttonText: "View groups",
                    onTap: () {},
                  ),
                  _featureCard(
                    icon: Icons.family_restroom_outlined,
                    title: "Family Support Access",
                    description:
                        "Manage how your family can support and view your journey.",
                    buttonText: "Manage family access",
                    onTap: () {},
                  ),
                  _featureCard(
                    icon: Icons.location_city_outlined,
                    title: "Neighborhood Access",
                    description:
                        "Discover local resources, services, and neighborhood support.",
                    buttonText: "View neighborhood",
                    onTap: () {},
                  ),

                  const SizedBox(height: 16),

                  // EDUCATION & HELP
                  _sectionTitle("Education & Help"),
                  const SizedBox(height: 8),
                  _featureCard(
                    icon: Icons.menu_book_outlined,
                    title: "Education Resources",
                    description:
                        "Access educational materials tailored to your journey.",
                    buttonText: "View resources",
                    onTap: () {},
                  ),
                  _featureCard(
                    icon: Icons.help_outline,
                    title: "Help & Feedback",
                    description:
                        "Get help, send feedback, and improve your experience.",
                    buttonText: "Get help",
                    onTap: () {},
                  ),

                  const SizedBox(height: 16),

                  // QUICK ACCESS
                  _sectionTitle("Quick Access"),
                  const SizedBox(height: 8),
                  _featureCard(
                    icon: Icons.support_agent_outlined,
                    title: "One-Touch Assistance",
                    description:
                        "Quick access to urgent help and support when you need it.",
                    buttonText: "Get assistance",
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
