import 'package:ecom_craftybey/app/extensions/localiazion_extension.dart';
import 'package:ecom_craftybey/features/auth/data/models/sign_up_params.dart';
import 'package:ecom_craftybey/features/auth/presentation/providers/sign_up_provider.dart';
import 'package:ecom_craftybey/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:ecom_craftybey/features/auth/presentation/screens/verify_otp_screen.dart';
import 'package:ecom_craftybey/features/auth/presentation/widgets/app_logo.dart';
import 'package:ecom_craftybey/features/shared/utils/validators.dart';
import 'package:ecom_craftybey/features/shared/widgets/show_snack_bar_message.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../shared/widgets/central_progress_indecators.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static const String name = '/sign-up';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _cityNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final SignUpProvider _signUpProvider = SignUpProvider();
  bool _enableButton = false;

  @override
  Widget build(BuildContext context) {
    final textTheme = TextTheme.of(context);
    return ChangeNotifierProvider.value(
      value: _signUpProvider,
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
                      const SizedBox(height: 24),
                      AppLogo(widht: 80),
                      const SizedBox(height: 16),
                      Text('Create an Account', style: textTheme.titleLarge),
                      Text(
                        'SignIn your email and password',
                        style: textTheme.labelLarge,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _emailTEController,
                        textInputAction: .next,
                        keyboardType: .emailAddress,
                        decoration: InputDecoration(
                          hintText: context.localization.email,
                        ),
                        validator: (String? value) =>
                            Validators.validateEmail(value),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _firstNameController,
                        decoration: InputDecoration(hintText: 'First Name'),
                        validator: (String? value) => Validators.validateInput(
                          value,
                          "Enter Your First Name",
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _lastNameController,
                        decoration: InputDecoration(hintText: 'Last Name'),
                        validator: (String? value) => Validators.validateInput(
                          value,
                          "Enter Your lastName",
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _cityNameController,
                        decoration: InputDecoration(hintText: 'City'),
                        validator: (String? value) =>
                            Validators.validateInput(value, "Enter your City"),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _passwordController,
                        decoration: InputDecoration(
                          hintText: context.localization.password,
                        ),
                        validator: (String? value) =>
                            Validators.validatePassword(value),
                      ),
                      const SizedBox(height: 12),
                      Consumer<SignUpProvider>(
                        builder: (context, _, _) {
                          if (_signUpProvider.signUpInProgress) {
                            return CenteredProcessIndicator();
                          }

                          return FilledButton(
                            onPressed: _onTapSignUpButton,
                            child: Text('Sign Up'),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: _onTapSignInButton,
                        child: Text("Have an Account Sign In"),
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

  void _onTapSignUpButton() {
    if (_formKey.currentState!.validate()) {
      _signUp();
    }
  }

  Future<void> _signUp() async {
    SignUpParams params = SignUpParams(
      email: _emailTEController.text.trim(),
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      city: _cityNameController.text.trim(),
      phone: _phoneController.text.trim(),
      password: _passwordController.text.trim(),
    );
    final bool isSuccess = await _signUpProvider.signUp(params);
    if (mounted == false) {
      return;
    }
    if (isSuccess) {
      Navigator.pushNamed(
        context,
        VerifyOtpScreen.name,
        arguments: _emailTEController.text.trim(),
      );
    } else {
      showSnackBarMessage(context, _signUpProvider.errorMessage!);
    }
  }

  void _onTapSignInButton() {
    Navigator.pushNamed(context, SignInScreen.name);
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _emailTEController.dispose();
    _cityNameController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    super.dispose();
  }
}
