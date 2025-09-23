// This would typically connect to your backend
// For demo purposes, we'll simulate API calls

class AuthService {
  
  static Future<bool> sendOtp(String phone) async {
    // Simulate API call
    await Future.delayed(Duration(seconds: 2));
    return true;
  }

  static Future<bool> verifyOtp(String phone, String otp) async {
    // Simulate API verification
    await Future.delayed(Duration(seconds: 2));
    return otp == "123456"; // Demo OTP
  }

  static Future<bool> saveFarmDetails(Map<String, dynamic> details) async {
    // Simulate saving details
    await Future.delayed(Duration(seconds: 2));
    return true;
  }
}