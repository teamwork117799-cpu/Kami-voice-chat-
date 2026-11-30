import 'package:flutter/material.dart';

void main() {
  runApp(const KamiVoiceChat());
}
WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp();
class KamiVoiceChat extends StatelessWidget {
  const KamiVoiceChat({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kami Voice Chat',
      theme: ThemeData.dark(),
      home: Scaffold(
        backgroundColor: const Color(0xFF170B35),
        appBar: AppBar(
          title: const Text('Kami Voice Chat'),
          backgroundColor: const Color(0xFF5425A8),
        ),
        body: const Center(
          child: Text(
            'Welcome to Kami Voice Chat!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
