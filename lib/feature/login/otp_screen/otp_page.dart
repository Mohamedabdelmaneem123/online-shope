import 'package:e_commerce_app/feature/home_screen/home_view.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';
import 'otp_provider/otp_provider.dart';

class OtpScreen extends StatefulWidget {
  final String phone;
  const OtpScreen({required this.phone, Key? key}) : super(key: key);

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  String otpCode = "";

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (authProvider.isAuthenticated) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const Home_View()),
              (_) => false,
        );
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text("تأكيد OTP"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.lock, size: 80, color: Colors.blue),
            const SizedBox(height: 16),
            Text("أدخل الكود المكون من 6 أرقام المرسل إلى\n${widget.phone}"),
            const SizedBox(height: 24),

            PinCodeTextField(
              appContext: context,
              length: 6,
              keyboardType: TextInputType.number,
              onChanged: (value) => otpCode = value,
            ),

            if (authProvider.errorMessage != null) ...[
              const SizedBox(height: 8),
              Text(authProvider.errorMessage!, style: const TextStyle(color: Colors.red)),
            ],

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: () {
                if (otpCode.length == 6) {
                  authProvider.verifyOtp(otpCode);
                }
              },
              child: const Text("تحقق"),
            ),

            const SizedBox(height: 16),

            authProvider.secondsRemaining > 0
                ? Text("يمكنك إعادة الإرسال بعد ${authProvider.secondsRemaining} ثانية")
                : TextButton(
              onPressed: () {
                authProvider.resendOtp(widget.phone);
              },
              child: const Text("إعادة إرسال OTP"),
            ),
          ],
        ),
      ),
    );
  }
}
