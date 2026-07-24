import 'package:ecom_craftybey/app/extensions/localiazion_extension.dart';
import 'package:ecom_craftybey/features/auth/data/models/sign_in_params.dart';
import 'package:ecom_craftybey/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:ecom_craftybey/features/auth/presentation/widgets/app_logo.dart';
import 'package:ecom_craftybey/features/shared/utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../shared/presention/presentation/main_nav_holder_screen.dart';
import '../../../shared/widgets/show_snack_bar_message.dart';
import '../providers/sign_in_provider.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  static const String name = '/signIn';

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final SignInProvider _signInProvider = SignInProvider();

  @override
  Widget build(BuildContext context) {
    final textTheme = TextTheme.of(context);
    return ChangeNotifierProvider.value(
      value: _signInProvider,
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
                      Text('Welcome Back', style: textTheme.titleLarge),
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
                      SizedBox(height: 8),
                      TextFormField(
                        controller: _passwordController,
                        decoration: InputDecoration(
                          hintText: context.localization.password,
                        ),
                        validator: (String? value) =>
                            Validators.validatePassword(value),
                      ),
                      const SizedBox(height: 12),
                      FilledButton(
                        onPressed: _onTapSignInButton,
                        child: Text("Sign In"),
                      ),
                      const SizedBox(height: 16),
                      Consumer<SignInProvider>(
                        builder: (context, _, _) {
                          if (_signInProvider.signInInProgress) {
                            return CircularProgressIndicator();
                          }
                          return TextButton(
                            onPressed: _onTapSignUpButton,
                            child: Text("Don't have Account Sign Up"),
                          );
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

  void _onTapSignInButton() {
    if (_formKey.currentState!.validate()) {
      _signIn();
    }
  }

  Future<void> _signIn() async {
    SignInParams params = SignInParams(
      email: _emailTEController.text.trim(),
      password: _passwordController.text.trim(),
    );
    final bool isSuccess = await _signInProvider.signIn(params);
    if (mounted == false) {
      return;
    }
    if (isSuccess) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        MainNavHolderScreen.name,
        (_) => false,
      );
    } else {
      showSnackBarMessage(context, _signInProvider.errorMessage!);
    }
  }

  void _onTapSignUpButton() {
    Navigator.pushNamed(context, SignUpScreen.name);
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _emailTEController.dispose();
    super.dispose();
  }
}
