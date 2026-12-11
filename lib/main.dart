
import 'package:flutter/material.dart';
import 'core/supabase_config.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  String? startupError;

  try {
    await SupabaseConfig.initialize();
  } catch (error) {
    startupError = error.toString();
  }

  runApp(AdorLiveApp(startupError: startupError));
}

class AdorLiveApp extends StatelessWidget {
  final String? startupError;

  const AdorLiveApp({
    super.key,
    this.startupError,
  });

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF9147FF);

    return MaterialApp(
      title: 'Ador Live',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF100B1B),
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: startupError == null
          ? const AdorHomePage()
          : StartupErrorPage(error: startupError!),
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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(
                Icons.graphic_eq_rounded,
                size: 95,
                color: Color(0xFF9147FF),
              ),
              SizedBox(height: 20),
              Text(
                'Ador Live',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Connect • Talk • Make Friends',
                style: TextStyle(color: Colors.white70),
              ),
              SizedBox(height: 25),
              Text(
                'Welcome to Ador Live!',
                style: TextStyle(color: Color(0xFFB78AFF)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class StartupErrorPage extends StatelessWidget {
  final String error;

  const StartupErrorPage({
    super.key,
    required this.error,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.cloud_off_rounded,
                size: 65,
                color: Colors.redAccent,
              ),
              const SizedBox(height: 20),
              const Text(
                'Supabase Connection Error',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              SelectableText(
                error,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
