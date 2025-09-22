import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:open_file/open_file.dart';
import 'dart:io';
import '../../core/constants/colors.dart';
import '../../services/permission_service.dart';



class ChatbotPage extends StatefulWidget {
  const ChatbotPage({Key? key}) : super(key: key);

  @override
  _ChatbotPageState createState() => _ChatbotPageState();
}

class _ChatbotPageState extends State<ChatbotPage> {
  final TextEditingController _messageController = TextEditingController();
  final List<ChatMessage> _messages = [];
  final ImagePicker _picker = ImagePicker();
  final stt.SpeechToText _speech = stt.SpeechToText();
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _initializeSpeech();
  }

  void _initializeSpeech() async {
    bool available = await _speech.initialize();
    if (!available) {
      print('Speech recognition not available');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Agriculture Assistant'),
        backgroundColor: AppColors.primaryGreen,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              reverse: true,
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return _buildMessageBubble(message);
              },
            ),
          ),
          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage message) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment:
            message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!message.isUser)
            CircleAvatar(
              backgroundColor: AppColors.primaryGreen,
              child: Icon(Icons.agriculture, color: Colors.white, size: 20),
            ),
          SizedBox(width: 8),
          Flexible(
            child: Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: message.isUser
                    ? AppColors.primaryGreen
                    : AppColors.lightGreen,
                borderRadius: BorderRadius.circular(16),
              ),
              child: _buildMessageContent(message),
            ),
          ),
          if (message.isUser) SizedBox(width: 8),
          if (message.isUser)
            CircleAvatar(
              backgroundColor: AppColors.accentGreen,
              child: Icon(Icons.person, color: Colors.white, size: 20),
            ),
        ],
      ),
    );
  }

  Widget _buildMessageContent(ChatMessage message) {
    if (message.isImage) {
      return Image.file(File(message.message), width: 200, height: 200);
    } else if (message.isFile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.insert_drive_file, size: 40),
          SizedBox(height: 8),
          Text(
            message.fileName ?? 'File',
            style: TextStyle(color: Colors.white),
          ),
          ElevatedButton(
            onPressed: () => _openFile(message.message),
            child: Text('Open File'),
          ),
        ],
      );
    } else {
      return Text(
        message.message,
        style: TextStyle(color: Colors.white),
      );
    }
  }

  Widget _buildInputArea() {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.dividerColor)),
      ),
      child: Row(
        children: [
          // Left side - input methods
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.attach_file, color: AppColors.primaryGreen),
                onPressed: _attachFile,
              ),
              IconButton(
                icon: Icon(Icons.photo_camera, color: AppColors.primaryGreen),
                onPressed: _takePhoto,
              ),
              IconButton(
                icon: Icon(Icons.image, color: AppColors.primaryGreen),
                onPressed: _pickImage,
              ),
              IconButton(
                icon: Icon(_isListening ? Icons.mic_off : Icons.mic, 
                    color: _isListening ? Colors.red : AppColors.primaryGreen),
                onPressed: _isListening ? _stopListening : _startListening,
              ),
            ],
          ),
          
          // Middle - text input
          Expanded(
            child: TextField(
              controller: _messageController,
              decoration: InputDecoration(
                hintText: 'Type your message...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
          ),
          
          // Right side - send button
          IconButton(
            icon: Icon(Icons.send, color: AppColors.primaryGreen),
            onPressed: _sendMessage,
          ),
        ],
      ),
    );
  }

  void _sendMessage() {
    if (_messageController.text.trim().isNotEmpty) {
      setState(() {
        _messages.insert(0, ChatMessage(
          message: _messageController.text,
          isUser: true,
          isImage: false,
          isFile: false,
          timestamp: DateTime.now(),
        ));
        _messageController.clear();
      });
      _simulateBotResponse();
    }
  }

  void _simulateBotResponse() {
    Future.delayed(Duration(seconds: 1), () {
      setState(() {
        _messages.insert(0, ChatMessage(
          message: 'Thank you for your message. How can I help you with your agricultural queries?',
          isUser: false,
          isImage: false,
          isFile: false,
          timestamp: DateTime.now(),
        ));
      });
    });
  }

  Future<void> _takePhoto() async {
    try {
      final hasPermission = await PermissionService.requestCameraPermission();
      if (!hasPermission) return;

      final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
      if (photo != null) {
        setState(() {
          _messages.insert(0, ChatMessage(
            message: photo.path,
            isUser: true,
            isImage: true,
            isFile: false,
            timestamp: DateTime.now(),
          ));
        });
      }
    } catch (e) {
      print('Error taking photo: $e');
    }
  }

  Future<void> _pickImage() async {
    try {
      final hasPermission = await PermissionService.requestPhotosPermission();
      if (!hasPermission) return;

      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() {
          _messages.insert(0, ChatMessage(
            message: image.path,
            isUser: true,
            isImage: true,
            isFile: false,
            timestamp: DateTime.now(),
          ));
        });
      }
    } catch (e) {
      print('Error picking image: $e');
    }
  }

  Future<void> _attachFile() async {
    try {
      final hasPermission = await PermissionService.requestStoragePermission();
      if (!hasPermission) return;

      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.any,
        allowMultiple: false,
      );

      if (result != null && result.files.single.path != null) {
        PlatformFile file = result.files.first;
        setState(() {
          _messages.insert(0, ChatMessage(
            message: file.path!,
            isUser: true,
            isImage: false,
            isFile: true,
            fileName: file.name,
            timestamp: DateTime.now(),
          ));
        });
      }
    } catch (e) {
      print('Error attaching file: $e');
    }
  }

  Future<void> _startListening() async {
    try {
      final hasPermission = await PermissionService.requestMicrophonePermission();
      if (!hasPermission) return;

      setState(() => _isListening = true);
      _speech.listen(
        onResult: (result) {
          setState(() {
            _messageController.text = result.recognizedWords;
          });
        },
      );
    } catch (e) {
      print('Error starting speech recognition: $e');
      setState(() => _isListening = false);
    }
  }

  Future<void> _stopListening() async {
    _speech.stop();
    setState(() => _isListening = false);
  }

  Future<void> _openFile(String filePath) async {
    try {
      await OpenFile.open(filePath);
    } catch (e) {
      print('Error opening file: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Cannot open this file type')),
      );
    }
  }
}

class ChatMessage {
  final String message;
  final bool isUser;
  final bool isImage;
  final bool isFile;
  final String? fileName;
  final DateTime timestamp;

  ChatMessage({
    required this.message,
    required this.isUser,
    required this.isImage,
    required this.isFile,
    this.fileName,
    required this.timestamp,
  });
}