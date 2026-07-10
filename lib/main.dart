import 'package:flutter/material.dart';
import 'screens/chat_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const AiChatbotApp());
}

/// Root widget of the AI Chatbot Assistant app.
/// Kept intentionally tiny — all real UI lives in screens/ and widgets/.
class AiChatbotApp extends StatelessWidget {
  const AiChatbotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Chatbot Assistant',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.themeData,
      home: const ChatScreen(),
    );
  }
}
