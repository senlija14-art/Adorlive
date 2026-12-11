
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const AdorLiveApp());
}

class AdorLiveApp extends StatelessWidget {
  const AdorLiveApp({super.key});

  static const Color primaryPurple = Color(0xFF7B2CFF);
  static const Color darkBackground = Color(0xFF100B1B);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ador Live',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: darkBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryPurple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const AdorHomePage(),
    );
  }
}

class AdorHomePage extends StatelessWidget {
  const AdorHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.graphic_eq_rounded,
                  size: 90,
                  color: Color(0xFF9B5CFF),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Ador Live',
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Connect • Talk • Make Friends',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 35),
                const CircularProgressIndicator(
                  color: Color(0xFF9B5CFF),
                ),
                const SizedBox(height: 15),
                const Text(
                  'Welcome to Ador Live',
                  style: TextStyle(color: Colors.white60),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
