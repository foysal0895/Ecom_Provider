import 'package:ecom_craftybey/app/app_colors.dart';
import 'package:ecom_craftybey/features/auth/data/models/verify_otp_params.dart';
import 'package:ecom_craftybey/features/auth/presentation/providers/otp_time_provider.dart';
import 'package:ecom_craftybey/features/auth/presentation/providers/verify_otp_provider.dart';
import 'package:ecom_craftybey/features/auth/presentation/widgets/app_logo.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';

import '../../../shared/presention/presentation/main_nav_holder_screen.dart';
import '../../../shared/widgets/show_snack_bar_message.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key, required this.email});

  final String email;
  static const String name = '/verify_otp';

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final PinInputController _otpTEController = PinInputController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final OtpTimeProvider _otpTimeProvider = OtpTimeProvider(60);
  final VerifyOtpProvider _verifyOtpProvider = VerifyOtpProvider();

  @override
  void initState() {
    _otpTimeProvider.startTimer();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = TextTheme.of(context);
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: _otpTimeProvider),
        ChangeNotifierProvider.value(value: _verifyOtpProvider),
      ],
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
                      Consumer<VerifyOtpProvider>(
                        builder: (context, _, _) {
                          if (_verifyOtpProvider.verifyOtpInProgress) {
                            return Center(child: CircularProgressIndicator());
                          }
                          return FilledButton(
                            onPressed:_onTapVerifyOtpButton,
                            child: Text("Verify"),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      Consumer<OtpTimeProvider>(
                        builder: (context, _, _) {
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
                                    style: TextStyle(
                                      color: AppColors.themeColor,
                                    ),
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


  void _onTapVerifyOtpButton() {
    if (_formKey.currentState!.validate()) {
      _verifyOtp();
    }
  }

  Future<void> _verifyOtp() async {
    final bool isSuccess = await _verifyOtpProvider.verifyOtp(
      VerifyOtpParams(otp: _otpTEController.text, email: ''),
    );

    if (isSuccess) {
      Navigator.pushNamedAndRemoveUntil(
          context, MainNavHolderScreen.name, (predicate) => false);
    } else {
      showSnackBarMessage(context, _verifyOtpProvider.errorMessage!);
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
