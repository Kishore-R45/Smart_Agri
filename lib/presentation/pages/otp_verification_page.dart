import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/colors.dart';
import '../../core/utils/validators.dart';
import '../providers/auth_provider.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/rounded_button.dart';
import 'farm_details_page.dart';
import 'main_navigation_page.dart'; // ✅ new page import
import '../../data/models/user_model.dart';
import '../../services/auth_service.dart';

class OtpVerificationPage extends StatefulWidget {
  final String phone;
  final String? name;
  final bool isLogin;

  const OtpVerificationPage({
    Key? key,
    required this.phone,
    this.name,
    required this.isLogin,
  }) : super(key: key);

  @override
  _OtpVerificationPageState createState() => _OtpVerificationPageState();
}

class _OtpVerificationPageState extends State<OtpVerificationPage> {
  final _formKey = GlobalKey<FormState>();
  final _otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('OTP Verification'),
        backgroundColor: AppColors.primaryGreen,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(height: 32),
              Text(
                'Enter the OTP sent to',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 8),
              Text(
                widget.phone,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryGreen,
                ),
              ),
              SizedBox(height: 32),
              CustomTextField(
                label: 'OTP',
                keyboardType: TextInputType.number,
                controller: _otpController,
                validator: Validators.validateOtp,
              ),
              SizedBox(height: 32),
              RoundedButton(
                text: 'Verify OTP',
                isLoading: authProvider.isLoading,
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    authProvider.setLoading(true);
                    bool success = await AuthService.verifyOtp(
                      widget.phone,
                      _otpController.text,
                    );
                    authProvider.setLoading(false);

                    if (success) {
                      if (widget.isLogin) {
                        // ✅ For login, go directly to main navigation page
                        authProvider.setUser(
                          UserModel(
                            name: "Existing User",
                            phone: widget.phone,
                            isLoggedIn: true,
                            location: '', // Initialize with empty location
                          ),
                        );
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => MainNavigationPage()),
                        );
                      } else {
                        // ✅ For signup, go to farm details
                        authProvider.setUser(
                          UserModel(
                            name: widget.name!,
                            phone: widget.phone,
                            isLoggedIn: true,
                            location: '', // Initialize with empty location
                          ),
                        );
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => FarmDetailsPage()),
                        );
                      }
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Invalid OTP')),
                      );
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
