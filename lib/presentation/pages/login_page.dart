import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/colors.dart';
import '../../core/utils/validators.dart';
import '../providers/auth_provider.dart';
import '../providers/translation_provider.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/rounded_button.dart';
import 'otp_verification_page.dart';
import 'signup_page.dart';
import '../../services/auth_service.dart'; // Auth service

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final translationProvider = Provider.of<TranslationProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // You can switch between logo image or icon
              Image.asset(
                'assets/images/agri_logo.png',
                height: 120,
              ),
              // Or replace with:
              // Icon(Icons.agriculture, size: 100, color: AppColors.primaryGreen),

              SizedBox(height: 32),
              Text(
                translationProvider.translate('welcome_agriculture'),
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              SizedBox(height: 8),
              Text(
                translationProvider.translate('enter_phone_continue'),
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textLight,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 32),
              CustomTextField(
                label: translationProvider.translate('phone_number'),
                keyboardType: TextInputType.phone,
                controller: _phoneController,
                validator: Validators.validatePhone,
              ),
              SizedBox(height: 24),

              // Error display if any
              

              // Send OTP button
              RoundedButton(
                text: translationProvider.translate('Send OTP'),
                isLoading: authProvider.isLoading,
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    authProvider.setLoading(true);
                    bool success =
                        await AuthService.sendOtp(_phoneController.text);
                    authProvider.setLoading(false);

                    if (success) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OtpVerificationPage(
                            phone: _phoneController.text,
                            isLogin: true,
                          ),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Failed to send OTP')),
                      );
                    }
                  }
                },
              ),

              SizedBox(height: 16),

              // Signup navigation
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignupPage()),
                  );
                },
                child: Text(
                  translationProvider.translate('new_user_signup'),
                  style: TextStyle(
                    color: AppColors.primaryGreen,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }
}
