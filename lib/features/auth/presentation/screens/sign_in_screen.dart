import 'package:ecom_craftybey/app/extensions/localiazion_extension.dart';
import 'package:ecom_craftybey/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:ecom_craftybey/features/auth/presentation/widgets/app_logo.dart';
import 'package:ecom_craftybey/features/shared/utils/validators.dart';
import 'package:flutter/material.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  static const String name = '/signIn';

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey= GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final textTheme = TextTheme.of(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: Form(
                key: _formKey,
                autovalidateMode: .onUserInteraction,
                onChanged:(){},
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
                      validator:(String? value) => Validators.validateEmail(value),
                    ),
                    SizedBox(height: 8),
                    TextFormField(
                      controller: _passwordController,
                      decoration: InputDecoration(
                        hintText: context.localization.password,
                      ),
                      validator: (String? value) => Validators.validatePassword(value),
                    ),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: _onTapSignInButton,
                      child: Text("Sign In"),
                    ),
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: _onTapSignUpButton,
                      child: Text("Don't have Account Sign Up"),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onTapSignInButton() {
    if(_formKey.currentState!.validate()){
      //TODO:Call Sign In api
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
