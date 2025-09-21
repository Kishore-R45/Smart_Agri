import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../core/utils/validators.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/rounded_button.dart';
import 'otp_verification_page.dart';
import '../../services/auth_service.dart';

class SignupPage extends StatefulWidget {
  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Sign Up'),
        backgroundColor: AppColors.primaryGreen,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(height: 32),
              CustomTextField(
                label: 'Full Name',
                controller: _nameController,
                validator: Validators.validateName,
              ),
              SizedBox(height: 20),
              CustomTextField(
                label: 'Phone Number',
                keyboardType: TextInputType.phone,
                controller: _phoneController,
                validator: Validators.validatePhone,
              ),
              SizedBox(height: 32),
              RoundedButton(
                text: 'Continue',
                isLoading: _isLoading,
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    setState(() => _isLoading = true);
                    bool success = await AuthService.sendOtp(_phoneController.text);
                    setState(() => _isLoading = false);
                    
                    if (success) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OtpVerificationPage(
                            phone: _phoneController.text,
                            name: _nameController.text,
                            isLogin: false,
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
            ],
          ),
        ),
      ),
    );
  }
}