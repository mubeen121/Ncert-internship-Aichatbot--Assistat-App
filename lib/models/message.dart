/// Represents a single chat message in the conversation.
///
/// [text]   -> the actual message content
/// [isUser] -> true if the message was sent by the user,
///             false if it was sent by the AI assistant
/// [isError]-> true if this message represents an error state
/// [timestamp] -> when the message was created (used for display)
class Message {
  final String text;
  final bool isUser;
  final bool isError;
  final DateTime timestamp;

  Message({
    required this.text,
    required this.isUser,
    this.isError = false,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();
}
