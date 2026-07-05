import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'pages/login_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://wootfmjlbswnvkrhluar.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Indvb3RmbWpsYnN3bnZrcmhsdWFyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODEzMjM0NTIsImV4cCI6MjA5Njg5OTQ1Mn0.oe64DvDDg6j8LGRBjwVr40YRIpQgYBS_b3bjzpki-Lw',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PRABU GYM',
      theme: ThemeData.dark(),
      home: const LoginPage(),
    );
  }
}