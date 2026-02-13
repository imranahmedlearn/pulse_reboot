import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'localization/language_provider.dart';
import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ⭐ IMPORTANT: Initialize Supabase before runApp ⭐
  await Supabase.initialize(
    url: 'https://uxisqkediuyjrtfseklv.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InV4aXNxa2VkaXV5anJ0ZnNla2x2Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzA5MzA0MDIsImV4cCI6MjA4NjUwNjQwMn0.lvpIp6V3dOKHVzxYWrCN0d6OdsrCLpYXmF8MEvYKkLU',
  );

  runApp(
    ChangeNotifierProvider(
      create: (_) => LanguageProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = Provider.of<LanguageProvider>(context);

    return Directionality(
      textDirection: lang.direction,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'PulseRebout',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
