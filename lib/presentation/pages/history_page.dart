import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../data/models/chat_model.dart';

class ChatHistoryPage extends StatelessWidget {
  final List<ChatHistory> chatHistory = [
    ChatHistory(
      sessionId: '1',
      date: DateTime.now().subtract(Duration(days: 1)),
      messages: [
        ChatMessage(
          message: 'How to grow rice in Kerala?',
          isUser: true,
          timestamp: DateTime.now().subtract(Duration(hours: 2)),
        ),
        ChatMessage(
          message: 'Rice cultivation in Kerala requires proper water management...',
          isUser: false,
          timestamp: DateTime.now().subtract(Duration(hours: 1)),
        ),
      ],
    ),
    ChatHistory(
      sessionId: '2',
      date: DateTime.now().subtract(Duration(days: 3)),
      messages: [
        ChatMessage(
          message: 'Best time to plant coconut trees?',
          isUser: true,
          timestamp: DateTime.now().subtract(Duration(days: 3, hours: 2)),
        ),
        ChatMessage(
          message: 'Coconut trees are best planted during the monsoon season...',
          isUser: false,
          timestamp: DateTime.now().subtract(Duration(days: 3, hours: 1)),
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Chat History'),
        backgroundColor: AppColors.primaryGreen,
      ),
      body: ListView.builder(
        itemCount: chatHistory.length,
        itemBuilder: (context, index) {
          final history = chatHistory[index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: Icon(Icons.chat, color: AppColors.primaryGreen),
              title: Text('Chat Session - ${history.date.day}/${history.date.month}/${history.date.year}'),
              subtitle: Text(
                history.messages.first.message,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: Icon(Icons.chevron_right),
              onTap: () {
                // Navigate to chat detail
              },
            ),
          );
        },
      ),
    );
  }
}