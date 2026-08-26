import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uuid/uuid.dart';
import 'bloc/chat_bloc.dart';
import 'screens/chat_screen.dart';

void main() {
  final sessionId = const Uuid().v4();
  runApp(MyApp(sessionId: sessionId));
}

class MyApp extends StatelessWidget {
  final String sessionId;

  const MyApp({super.key, required this.sessionId});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CartPulse',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F172A), // Slate 900
        primaryColor: const Color(0xFF3B82F6), // Blue 500
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF3B82F6),
          secondary: Color(0xFF10B981), // Emerald 500 for success
          surface: Color(0xFF1E293B), // Slate 800
        ),
      ),
      home: BlocProvider(
        create: (context) => ChatBloc(sessionId: sessionId),
        child: ChatScreen(sessionId: sessionId),
      ),
    );
  }
}
