import 'dart:convert';
import 'package:http/http.dart' as http;

class HuggingFaceService {
  final String apiKey; // Your Hugging Face API key
  final String baseUrl = 'https://api-inference.huggingface.co/models';
  
  HuggingFaceService({required this.apiKey});

  // Language mapping for Indic languages
  static const Map<String, String> languageCodes = {
    'English': 'eng',
    'Hindi': 'hin',
    'Malayalam': 'mal',
    'Tamil': 'tam',
    'Telugu': 'tel',
    'Kannada': 'kan',
    'Bengali': 'ben',
    'Marathi': 'mar',
    'Gujarati': 'guj',
    'Punjabi': 'pan',
  };

  Future<String> translateText(String text, String from, String to) async {
    try {
      // For ai4bharat/indictrans2 model
      final uri = Uri.parse('https://api-inference.huggingface.co/models/ai4bharat/indictrans2-en-indic-dist-200M');
      
      final response = await http.post(
        uri,
        headers: {
          'Authorization': 'Bearer $apiKey',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'inputs': text,
          'parameters': {
            'src_lang': languageCodes[from] ?? 'eng',
            'tgt_lang': languageCodes[to] ?? 'eng',
          }
        }),
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        
        // Handle different response formats
        if (jsonResponse is List && jsonResponse.isNotEmpty) {
          final firstItem = jsonResponse[0];
          if (firstItem is Map && firstItem.containsKey('translation_text')) {
            return firstItem['translation_text'];
          }
          return firstItem.toString();
        } else if (jsonResponse is Map && jsonResponse.containsKey('translation_text')) {
          return jsonResponse['translation_text'];
        } else {
          // If response is the translated text directly
          return response.body;
        }
      } else if (response.statusCode == 503) {
        // Model is loading, retry after delay
        await Future.delayed(Duration(seconds: 5));
        return await translateText(text, from, to);
      } else {
        throw Exception('Translation failed: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      print('Translation error: $e');
      return text; // Return original text if translation fails
    }
  }

  // Batch translate with delay to avoid rate limits
  Future<Map<String, String>> translateMap(
    Map<String, String> texts, 
    String from, 
    String to
  ) async {
    final translatedMap = <String, String>{};
    
    for (final entry in texts.entries) {
      try {
        final translatedText = await translateText(entry.value, from, to);
        translatedMap[entry.key] = translatedText;
        
        // Add delay to avoid rate limiting
        await Future.delayed(Duration(milliseconds: 500));
      } catch (e) {
        print('Failed to translate "${entry.key}": $e');
        translatedMap[entry.key] = entry.value; // Fallback to original
      }
    }
    
    return translatedMap;
  }

  // Check if model is ready
  Future<bool> checkModelStatus() async {
    try {
      final response = await http.get(
        Uri.parse('https://api-inference.huggingface.co/models/ai4bharat/indictrans2-indic-en-1B'),
        headers: {'Authorization': 'Bearer $apiKey'},
      );
      
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}