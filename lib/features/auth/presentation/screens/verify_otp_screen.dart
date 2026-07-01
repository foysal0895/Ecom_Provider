import 'package:ecom_craftybey/app/app_colors.dart';
import 'package:ecom_craftybey/features/auth/presentation/providers/otp_time_provider.dart';
import 'package:ecom_craftybey/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:ecom_craftybey/features/auth/presentation/widgets/app_logo.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  static const String name = '/verify_otp';

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final PinInputController _otpTEController = PinInputController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final OtpTimeProvider _otpTimeProvider = OtpTimeProvider(60);

@override
  void initState() {
  _otpTimeProvider.startTimer();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final textTheme = TextTheme.of(context);
    return ChangeNotifierProvider.value(
      value: _otpTimeProvider,
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: Form(
                  key: _formKey,
                  autovalidateMode: .onUserInteraction,
                  onChanged: () {},
                  child: Column(
                    children: [
                      const SizedBox(height: 80),
                      AppLogo(widht: 100),
                      const SizedBox(height: 16),
                      Text('Enter OTP Code ', style: textTheme.titleLarge),
                      Text(
                        'Enter otp that sent to your email',
                        style: textTheme.labelLarge,
                      ),
                      const SizedBox(height: 12),
                      MaterialPinField(
                        length: 4,
                        pinController: _otpTEController,
                        keyboardType: .number,
                        obscureText: true,
                        blinkWhenObscuring: true,
                        theme: MaterialPinTheme(
                          fillColor: Colors.transparent,
                          focusedFillColor: Colors.transparent,
                          filledBorderColor: AppColors.themeColor,
                        ),
                      ),
                      const SizedBox(height: 12),
                      FilledButton(
                        onPressed: _onTapVerifyButton,
                        child: Text("Verify"),
                      ),
                      const SizedBox(height: 16),
                      Consumer<OtpTimeProvider>(
                        builder: (context,_,_ ) {
                          if (_otpTimeProvider.secondsLeft == 0) {
                            return TextButton(
                              onPressed: _onTapResendCodeButton,
                              child: Text("Resend Code"),
                            );
                          } else {
                            return RichText(
                              text: TextSpan(
                                style: TextStyle(color: Colors.black),
                                children: [
                                  TextSpan(text: "Resend OTP after "),
                                  TextSpan(
                                    text: '${_otpTimeProvider.secondsLeft}s',
                                    style: TextStyle(color: AppColors.themeColor),
                                  ),
                                ],
                              ),
                            );
                          }
                        },
                      ),

                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onTapVerifyButton() {
    if (_formKey.currentState!.validate()) {
      //TODO:Call Sign In api
    }
  }

  void _onTapResendCodeButton() {
   _otpTimeProvider.startTimer();
  }

  @override
  void dispose() {
    _otpTEController.dispose();
    super.dispose();
  }
}
