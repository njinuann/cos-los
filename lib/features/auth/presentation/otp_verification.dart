import 'dart:async';
import 'package:flutter/material.dart';
import 'package:nawiriapp/core/components/custom_button.dart';
import 'package:nawiriapp/core/themes/app_theme.dart';
import 'package:nawiriapp/features/auth/providers/auth_provider.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';
import 'package:sms_autofill/sms_autofill.dart';

class OTPVerificationModal extends StatefulWidget {
  final VoidCallback onVerified;
  final Future<String> Function(String) onResendOTP;
  final Future<bool> Function(String) onVerifyOTP;

  const OTPVerificationModal({
    Key? key,
    required this.onVerified,
    required this.onVerifyOTP,
    required this.onResendOTP,
  }) : super(key: key);

  @override
  _OTPVerificationModalState createState() => _OTPVerificationModalState();
}

class _OTPVerificationModalState extends State<OTPVerificationModal> with CodeAutoFill {

  final PinInputController _otpController = PinInputController();
  final SmsAutoFill _smsAutoFill = SmsAutoFill();
  StreamSubscription<void>? _codeSub;

  bool _otpSent = false;
  int _countdown = 30;
  Timer? _timer;
  String? _errorMessage;
  String? _successMessage;

  bool _isVerifying = false;
  bool _isResending = false;
  bool  _canVerify = false;

  String? _userName;

  @override
  void initState() {
    super.initState();
    _otpSent = true;
    _startCountdown();
    _loadUserProfile();
    listenForCode();
  }

  @override
  void codeUpdated() {
    final foundCode = code;
    if (foundCode != null && foundCode.isNotEmpty) {
      setState(() {
        _otpController.text = foundCode;
        _canVerify = foundCode.length == 6;
      });
      if (!_isVerifying) _verifyOTP();
    }
  }

  Future<void> _loadUserProfile() async {
    final signature = await SmsAutoFill().getAppSignature;
    print("App signature "+signature);

    final userName = await context.read<AuthProvider>().getUserProfile();

    if (!mounted) return;

    setState(() {
      _userName = userName;
    });
  }

  @override
  void dispose() {
    SmsAutoFill().unregisterListener();
    cancel();
    _timer?.cancel();
    _otpController.dispose();
    super.dispose();
  }

  void _startCountdown() {
    _timer?.cancel();
    _countdown = 60;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdown > 0) {
        setState(() => _countdown--);
      } else {
        timer.cancel();
      }
    });
  }

  /* resent otp */
  Future<void> _resendOTP() async {
    _otpController.clear();
    if (_userName == null || _userName!.isEmpty) {
      setState(() {
        _errorMessage = 'Username is missing.';
        _successMessage = null;
      });
      return;
    }

    setState(() {
      _isResending = true;
      _errorMessage = null;
      _successMessage = null;
      _otpController.clear();
    });

    try {
      final message = await widget.onResendOTP(_userName!);
      if (!mounted) return;

        setState(() {
          _otpSent = true;
          _isResending = false;
          _successMessage = message;
        });
        _startCountdown();
      Future.delayed(const Duration(seconds: 3), () {
        if (!mounted) return;

        setState(() {
          _successMessage = null;
        });
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = 'Failed to resend OTP. Please try again.';
        _isResending = false;
      });
    }
  }

  Future<void> _verifyOTP() async {
    if (_isVerifying) return;
    setState(() {
      _isVerifying  = true;
      _errorMessage = null;
    });

    try {
      final success = await widget.onVerifyOTP(_otpController.text);
      if (!mounted) return;
      if (success) {
        widget.onVerified();
      } else {
        if (!mounted) return;
        setState(() {

          _errorMessage = 'Invalid OTP. Please try again.';
          _isVerifying = false;
        });
      }
    } catch (e) {
      if (!mounted) return;
      print("exception in verify OTP ,$e");
      setState(() {
        _errorMessage = 'Invalid OTP. Please try again.';
        _isVerifying = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final dialogWidth = MediaQuery.of(context).size.width * 0.9;
    return Dialog(
      backgroundColor: AppTheme.wvWhite,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: SizedBox(
          width: dialogWidth,
          child: SingleChildScrollView(
          child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'We sent a verification code to registered phone number',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppTheme.darkBackgroundColor,
              ),
            ),
            SizedBox(height: 20),

            LayoutBuilder(
              builder: (context, constraints) {
                return AutofillGroup(
                child: MaterialPinField(
                  length: 6,
                  autoFocus: true,
                  keyboardType: TextInputType.number,
                  pinController: _otpController,
                  autofillHints: const [AutofillHints.oneTimeCode],
                  textInputAction: TextInputAction.done,
                  theme: MaterialPinTheme(
                    shape: MaterialPinShape.outlined,
                    cellSize: const Size(36, 56),

                    borderColor: Colors.grey.shade300,
                    fillColor: Colors.white,

                    // Focused cell
                    focusedBorderColor: AppTheme.primaryColor,
                    focusedFillColor: Colors.white,

                    // Filled cells
                    filledBorderColor: AppTheme.primaryColor,
                    filledFillColor: Colors.white,

                    // Completed PIN
                    completeBorderColor: AppTheme.primaryColor,
                    completeFillColor: Colors.white,

                    // Error state
                    errorBorderColor: Colors.orange,
                    errorFillColor: const Color(0xFFFFF8E1),
                    errorColor: Colors.orange,
                    enableErrorShake: false,
                  ),
                  onChanged: (value) {
                    setState(() {
                      _canVerify = value.length == 6;
                    });
                  },
                  onCompleted: (_) {
                    if (!_isVerifying) {
                      _verifyOTP();
                    }
                  },
                ),);
              },
            ),

            if (_errorMessage != null) ...[
              SizedBox(height: 16),
              Text(
                _errorMessage!,
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 12,
                ),
              ),
            ],
            if (_successMessage != null) ...[
              const SizedBox(height: 16),
              Text(
                _successMessage!,
                style: const TextStyle(
                  color: Colors.green,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],

            SizedBox(height: 20),

            if (_otpSent)
              CustomButton(
                label: _isVerifying ? 'Verifying...' : 'Verify OTP',
                onPressed: () => _verifyOTP(),
              )
            else
              CustomButton(
                label: _isResending ? 'Sending...' : 'Send OTP',
                onPressed: () =>  _resendOTP(),
              ),

            SizedBox(height: 16),

            if (_otpSent && _countdown > 0)
              Text(
                'Resend OTP in $_countdown seconds',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                ),
              )
            else if (_otpSent)
              TextButton(
                onPressed: _countdown == 0 ? _resendOTP : null,
                child: Text(
                  'Resend OTP',
                  style: TextStyle(
                    fontSize: 12,
                    color: _countdown == 0 ? AppTheme.primaryColor : Colors.grey,
                  ),
                ),
              ),
          ],
        ),
      ),
          ),
        ),
    );
  }

  String maskPhone(String phone) {
    if (phone.length <= 3) return phone;
    return '*' * (phone.length - 3) + phone.substring(phone.length - 3);
  }
}
