import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../services/huggingface_service.dart';

class TranslationProvider with ChangeNotifier {
  final HuggingFaceService huggingFaceService;
  Map<String, String> _translations = {};
  String _currentLanguage = 'English';
  bool _isLoading = false;
  String? _error;

  // App texts that need translation
  static const Map<String, String> _appTexts = {
    // Common UI
    'app_title': 'Kerala Agriculture',
    'welcome': 'Welcome',
    'loading': 'Loading...',
    'error': 'Error',
    'success': 'Success',
    'save': 'Save',
    'cancel': 'Cancel',
    'delete': 'Delete',
    'edit': 'Edit',
    
    // Navigation
    'chat': 'Chat',
    'features': 'Features',
    'profile': 'Profile',
    'history': 'History',
    'calendar': 'Calendar',
    'schemes': 'Schemes',
    'officers': 'Officers',
    'language': 'Language',
    'faq': 'FAQ',
    'helpline': 'Helpline',
    
    // Authentication
    'login': 'Login',
    'signup': 'Sign Up',
    'logout': 'Logout',
    'phone_number': 'Phone Number',
    'otp': 'OTP',
    'verify': 'Verify',
    'resend_otp': 'Resend OTP',
    
    // Profile
    'full_name': 'Full Name',
    'soil_type': 'Soil Type',
    'water_availability': 'Water Availability',
    'crop_types': 'Crop Types',
    'location': 'Location',
    'refresh_location': 'Refresh Location',
    
    // Chat
    'type_message': 'Type your message...',
    'send': 'Send',
    'agriculture_advisor': 'Agriculture Advisor',
    'chat_history': 'Chat History',
    
    // Farm Details
    'farm_details': 'Farm Details',
    'select_soil_type': 'Select Soil Type',
    'add_crop_type': 'Add Crop Type',
    'save_changes': 'Save Changes',
    
    // Schemes & Help
    'government_schemes': 'Government Schemes',
    'agriculture_officers': 'Agriculture Officers',
    'emergency_helpline': 'Emergency Helpline',
    'technical_support': 'Technical Support',
    'crop_calendar': 'Crop Calendar',
    
    // Soil Types
    'alluvial_soil': 'Alluvial Soil',
    'black_soil': 'Black Soil',
    'red_soil': 'Red Soil',
    'laterite_soil': 'Laterite Soil',
    'mountain_soil': 'Mountainous Soil',
    
    // Messages
    'welcome_agriculture': 'Welcome to Kerala Agriculture',
    'enter_phone_continue': 'Enter your phone number to continue',
    'new_user_signup': 'New User? Sign Up',
    'profile_updated': 'Profile updated successfully',
    'location_updated': 'Location updated',
  };

  TranslationProvider(this.huggingFaceService) {
    _loadSavedLanguage();
  }

  Map<String, String> get translations => _translations;
  String get currentLanguage => _currentLanguage;
  bool get isLoading => _isLoading;
  String? get error => _error;

  String translate(String key) {
    return _translations[key] ?? _appTexts[key] ?? key;
  }

  Future<void> _loadSavedLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedLang = prefs.getString('app_language');
      final savedTranslations = prefs.getString('translations_${savedLang ?? 'English'}');
      
      if (savedLang != null) {
        _currentLanguage = savedLang;
      }
      
      if (savedTranslations != null) {
        _translations = Map<String, String>.from(json.decode(savedTranslations));
      } else {
        // Initialize with English
        _translations = Map.from(_appTexts);
      }
      
      notifyListeners();
    } catch (e) {
      print('Error loading saved language: $e');
      _translations = Map.from(_appTexts);
    }
  }

  Future<void> changeLanguage(String newLanguage) async {
    if (_currentLanguage == newLanguage || _isLoading) return;
    
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      
      // Check if we have cached translations for this language
      final cachedTranslations = prefs.getString('translations_$newLanguage');
      
      if (cachedTranslations != null) {
        // Use cached translations (instant switch)
        _translations = Map<String, String>.from(json.decode(cachedTranslations));
        _currentLanguage = newLanguage;
        await prefs.setString('app_language', newLanguage);
      } else if (newLanguage == 'English') {
        // Switch to English (original text)
        _translations = Map.from(_appTexts);
        _currentLanguage = newLanguage;
        await prefs.setString('app_language', newLanguage);
      } else {
        // Show loading indicator while translating
        _translations = _createLoadingTranslations();
        _currentLanguage = newLanguage;
        notifyListeners();
        
        // Fetch translations from Hugging Face
        final newTranslations = await huggingFaceService.translateMap(
          _appTexts, 
          'English', 
          newLanguage
        );
        
        _translations = newTranslations;
        
        // Cache the translations for future use
        await prefs.setString('app_language', newLanguage);
        await prefs.setString(
          'translations_$newLanguage', 
          json.encode(newTranslations)
        );
      }
      
      _isLoading = false;
      notifyListeners();
      
    } catch (e) {
      _isLoading = false;
      _error = 'Failed to change language: $e';
      _translations = Map.from(_appTexts); // Revert to English
      notifyListeners();
      print('Error changing language: $e');
    }
  }

  Map<String, String> _createLoadingTranslations() {
    final loadingTranslations = Map<String, String>.from(_appTexts);
    // Add loading indicator to all texts
    for (final key in loadingTranslations.keys) {
      loadingTranslations[key] = '...';
    }
    return loadingTranslations;
  }

  Future<void> preloadCommonLanguages() async {
    final commonLanguages = ['Hindi', 'Malayalam', 'Tamil', 'Telugu'];
    
    for (final language in commonLanguages) {
      try {
        final translations = await huggingFaceService.translateMap(
          _createEssentialTexts(), // Translate only essential texts for preloading
          'English', 
          language
        );
        
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(
          'translations_$language', 
          json.encode(translations)
        );
        
        print('Preloaded translations for $language');
      } catch (e) {
        print('Failed to preload $language: $e');
      }
    }
  }

  Map<String, String> _createEssentialTexts() {
    // Only preload essential texts to save API calls
    return {
      'app_title': 'Kerala Agriculture',
      'welcome': 'Welcome',
      'chat': 'Chat',
      'features': 'Features',
      'profile': 'Profile',
      'login': 'Login',
      'logout': 'Logout',
      'save': 'Save',
      'cancel': 'Cancel',
    };
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}