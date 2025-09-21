class ChatMessage {
  final String message;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.message,
    required this.isUser,
    required this.timestamp,
  });
}

class ChatHistory {
  final String sessionId;
  final List<ChatMessage> messages;
  final DateTime date;

  ChatHistory({
    required this.sessionId,
    required this.messages,
    required this.date,
  });
}