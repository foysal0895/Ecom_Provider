import 'package:ecom_craftybey/app/providers/auth_controller.dart';
import 'package:ecom_craftybey/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:ecom_craftybey/features/shared/presention/presentation/main_nav_holder_screen.dart';
import 'package:ecom_craftybey/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import '../widgets/app_logo.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const String name = '/splash';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    _moveToNextScreen();
    super.initState();
  }

  Future<void> _moveToNextScreen() async {
    await Future.delayed(Duration(seconds: 2));
    if (await AuthController.isLoggedIn()) {
      await AuthController.getUserData();
    }
    if (mounted == false) {
      return;
    }
    Navigator.pushNamedAndRemoveUntil(
      context,
      MainNavHolderScreen.name,
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Spacer(),
          //ThemeToggle(),
          Center(child: AppLogo()),
          Spacer(),
          Column(
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 8),
              Text(
                "${AppLocalizations.of(context)?.version}1.0.0",
                style: TextStyle(color: Colors.black),
              ),
              SizedBox(height: 12),
            ],
          ),
        ],
      ),
    );
  }
}
