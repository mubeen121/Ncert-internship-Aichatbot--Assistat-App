import 'package:flutter/material.dart';
import '../models/message.dart';
import '../services/chat_service.dart';
import '../theme/app_theme.dart';
import '../widgets/chat_app_bar.dart';
import '../widgets/chat_bubble.dart';
import '../widgets/message_input.dart';
import '../widgets/typing_indicator.dart';

/// The main (and only) screen of the app — displays the chat history,
/// the typing indicator, and the message input bar.
///
/// All screen-level state (messages list, loading flag, scroll control)
/// lives here, while the visual pieces are broken out into their own
/// widget files under lib/widgets/ for readability and reuse.
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final ChatService _chatService = ChatService();

  final List<Message> _messages = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Friendly greeting shown when the app first opens
    _messages.add(
      Message(
        text:
            "Hello! I'm your AI Assistant. Ask me anything — homework help, "
            "quick facts, or just a chat. How can I help you today?",
        isUser: false,
      ),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent + 120,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  /// Builds the short conversation history (last few turns) to send
  /// along with the new prompt, so the AI has some context.
  List<Map<String, String>> _buildHistory() {
    final recent = _messages.length > 10
        ? _messages.sublist(_messages.length - 10)
        : _messages;
    return recent
        .where((m) => !m.isError)
        .map((m) => {
              "role": m.isUser ? "user" : "assistant",
              "content": m.text,
            })
        .toList();
  }

  Future<void> _handleSend() async {
    final text = _textController.text.trim();
    if (text.isEmpty || _isLoading) return;

    final history = _buildHistory();

    setState(() {
      _messages.add(Message(text: text, isUser: true));
      _isLoading = true;
    });
    _textController.clear();
    _scrollToBottom();

    try {
      final reply = await _chatService.sendToAI(text, history);
      setState(() {
        _messages.add(Message(text: reply, isUser: false));
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _messages.add(
          Message(
            text: e.toString().replaceFirst("Exception: ", ""),
            isUser: false,
            isError: true,
          ),
        );
        _isLoading = false;
      });
    }
    _scrollToBottom();
  }

  void _handleClearChat() {
    setState(() {
      _messages.clear();
      _messages.add(
        Message(
          text: "Chat cleared. What would you like to talk about?",
          isUser: false,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ChatAppBar(onClear: _handleClearChat),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(vertical: 14),
                itemCount: _messages.length + (_isLoading ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == _messages.length) {
                    return const TypingIndicator();
                  }
                  return ChatBubble(message: _messages[index]);
                },
              ),
            ),
            MessageInput(
              controller: _textController,
              onSend: _handleSend,
              isLoading: _isLoading,
            ),
          ],
        ),
      ),
    );
  }
}
