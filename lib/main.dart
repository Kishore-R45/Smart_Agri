import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

// Providers
import 'presentation/providers/auth_provider.dart';
import 'presentation/providers/translation_provider.dart';

// Services
import 'services/huggingface_service.dart';

// Pages
import 'presentation/pages/login_page.dart';
import 'presentation/pages/main_navigation_page.dart';

// Widgets
import 'presentation/widgets/location_detector.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hugging Face service with your API key
  await dotenv.load(fileName: ".env");
  final huggingFaceService = HuggingFaceService(
    apiKey: dotenv.env['HF_API_KEY'] ?? '', // Get from https://huggingface.co/settings/tokens
  );

  runApp(MyApp(huggingFaceService: huggingFaceService));
}

class MyApp extends StatelessWidget {
  final HuggingFaceService huggingFaceService;

  const MyApp({Key? key, required this.huggingFaceService}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(
          create: (_) => TranslationProvider(huggingFaceService),
        ),
      ],
      child: Consumer<TranslationProvider>(
        builder: (context, translationProvider, child) {
          return MaterialApp(
            title: translationProvider.translate('app_title'),
            theme: ThemeData(
              primarySwatch: Colors.green,
              visualDensity: VisualDensity.adaptivePlatformDensity,
              fontFamily: 'Poppins',
            ),
            home: Consumer<AuthProvider>(
              builder: (context, authProvider, child) {
                if (authProvider.user?.isLoggedIn == true) {
                  return LocationDetector(
                    child: MainNavigationPage(),
                  );
                } else {
                  return LoginPage();
                }
              },
            ),
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
