import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? _verificationId;
  int? _resendToken;
  bool _isAuthenticated = false;
  String? _errorMessage;
  int _secondsRemaining = 0;
  Timer? _timer;

  bool get isAuthenticated => _isAuthenticated;
  String? get errorMessage => _errorMessage;
  int get secondsRemaining => _secondsRemaining;
  bool get canResend => _secondsRemaining == 0;

  Future<void> sendOtp(String phone) async {
    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phone,
        timeout: const Duration(seconds: 60),
        forceResendingToken: _resendToken,
        verificationCompleted: (PhoneAuthCredential credential) async {
          await _auth.signInWithCredential(credential);
          _isAuthenticated = true;
          notifyListeners();
        },
        verificationFailed: (e) {
          _errorMessage = e.message;
          notifyListeners();
        },
        codeSent: (String verId, int? forceResendToken) {
          _verificationId = verId;
          _resendToken = forceResendToken;
          _startResendCountdown();
          notifyListeners();
        },
        codeAutoRetrievalTimeout: (String verId) {
          _verificationId = verId;
        },
      );
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> verifyOtp(String otp) async {
    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: otp,
      );
      await _auth.signInWithCredential(credential);
      _isAuthenticated = true;
      notifyListeners();
    } catch (e) {
      _errorMessage = "الكود غير صحيح";
      notifyListeners();
    }
  }

  void resendOtp(String phone) {
    if (canResend) {
      sendOtp(phone);
    }
  }

  void _startResendCountdown() {
    _secondsRemaining = 60;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        _secondsRemaining--;
        notifyListeners();
      } else {
        _timer?.cancel();
        notifyListeners();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
