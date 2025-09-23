import 'api_service.dart';

class ChatService {
  // Send chat message to chatbot
  static Future<Map<String, dynamic>> sendChatMessage(
    String message, 
    String messageType, 
    String? sessionId,
  ) async {
    final data = {
      'message': message,
      'message_type': messageType,
      if (sessionId != null) 'session_id': sessionId,
    };

    return await ApiService.post('chatbot/chat/', data);
  }

  // Get chat history for specific session
  static Future<Map<String, dynamic>> getChatHistory(String sessionId) async {
    return await ApiService.get('chatbot/history/$sessionId/');
  }

  // Check chatbot health
  static Future<Map<String, dynamic>> checkChatbotHealth() async {
    return await ApiService.get('chatbot/health/');
  }

  // Delete chat session
  static Future<Map<String, dynamic>> deleteChatSession(String sessionId) async {
    return await ApiService.delete('chatbot/sessions/$sessionId/');
  }
}