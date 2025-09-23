import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/colors.dart';
import '../providers/translation_provider.dart';

class LanguagePage extends StatefulWidget {
  const LanguagePage({Key? key}) : super(key: key);

  @override
  _LanguagePageState createState() => _LanguagePageState();
}

class _LanguagePageState extends State<LanguagePage> {
  final List<Map<String, String>> languages = [
    {'code': 'en', 'name': 'English', 'nativeName': 'English'},
    {'code': 'hi', 'name': 'Hindi', 'nativeName': 'हिन्दी'},
    {'code': 'ml', 'name': 'Malayalam', 'nativeName': 'മലയാളം'},
    {'code': 'ta', 'name': 'Tamil', 'nativeName': 'தமிழ்'},
    {'code': 'te', 'name': 'Telugu', 'nativeName': 'తెలుగు'},
    {'code': 'kn', 'name': 'Kannada', 'nativeName': 'ಕನ್ನಡ'},
    {'code': 'bn', 'name': 'Bengali', 'nativeName': 'বাংলা'},
    {'code': 'mr', 'name': 'Marathi', 'nativeName': 'मराठी'},
    {'code': 'gu', 'name': 'Gujarati', 'nativeName': 'ગુજરાતી'},
    {'code': 'pa', 'name': 'Punjabi', 'nativeName': 'ਪੰਜਾਬੀ'},
  ];

  @override
  Widget build(BuildContext context) {
    final translationProvider = Provider.of<TranslationProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(translationProvider.translate('language')),
        backgroundColor: AppColors.primaryGreen,
      ),
      body: Column(
        children: [
          if (translationProvider.isLoading)
            LinearProgressIndicator(
              backgroundColor: AppColors.lightGreen,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryGreen),
            ),
          
          if (translationProvider.error != null)
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              color: Colors.red.shade50,
              child: Row(
                children: [
                  Icon(Icons.error, color: Colors.red),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      translationProvider.error!,
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close),
                    onPressed: translationProvider.clearError,
                  ),
                ],
              ),
            ),
          
          Expanded(
            child: ListView.builder(
              itemCount: languages.length,
              itemBuilder: (context, index) {
                final language = languages[index];
                final isSelected = translationProvider.currentLanguage == language['name'];
                final isTranslating = translationProvider.isLoading && isSelected;
                
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  color: isSelected ? AppColors.lightGreen.withOpacity(0.2) : Colors.white,
                  child: ListTile(
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.primaryGreen,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          language['code']!.toUpperCase(),
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                    title: Row(
                      children: [
                        Expanded(
                          child: Text(
                            language['name']!,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isSelected ? AppColors.primaryGreen : Colors.black,
                            ),
                          ),
                        ),
                        if (isTranslating)
                          SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.primaryGreen,
                            ),
                          ),
                      ],
                    ),
                    subtitle: Text(language['nativeName']!),
                    trailing: isSelected && !isTranslating
                        ? Icon(Icons.check_circle, color: AppColors.primaryGreen)
                        : null,
                    onTap: () async {
                      if (!translationProvider.isLoading) {
                        await translationProvider.changeLanguage(language['name']!);
                      }
                    },
                  ),
                );
              },
            ),
          ),
          
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  translationProvider.translate('language_change_hint'),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textLight,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                SizedBox(height: 8),
                ElevatedButton.icon(
                  onPressed: () {
                    translationProvider.preloadCommonLanguages();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Preloading common languages...'),
                        backgroundColor: AppColors.primaryGreen,
                      ),
                    );
                  },
                  icon: Icon(Icons.download),
                  label: Text('Preload Common Languages'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.lightGreen,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}