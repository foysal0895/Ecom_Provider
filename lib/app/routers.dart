import 'package:ecom_craftybey/features/auth/presentation/screens/account_screen.dart';
import 'package:ecom_craftybey/features/products/presentation/screens/product_details_screens.dart';
import 'package:ecom_craftybey/features/products/presentation/screens/product_list_by_category.dart';
import 'package:ecom_craftybey/features/shared/presention/presentation/main_nav_holder_screen.dart';
import 'package:ecom_craftybey/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:ecom_craftybey/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:ecom_craftybey/features/auth/presentation/screens/verify_otp_screen.dart';
import 'package:flutter/material.dart';
import '../features/auth/presentation/screens/splash_screen.dart';

class AppRoutes {
  static Route<dynamic>? onGenerateRoute(RouteSettings setting) {
    Widget widget = const SizedBox();
    switch (setting.name) {
      case SplashScreen.name:
        widget = const SplashScreen();
      case SignInScreen.name:
        widget = const SignInScreen();
      case SignUpScreen.name:
        widget = const SignUpScreen();
      case VerifyOtpScreen.name:
        final email = setting.arguments as String;
        widget = VerifyOtpScreen(email: email);
      case MainNavHolderScreen.name:
        widget = const MainNavHolderScreen();
      case AccountScreen.name:
        widget = const AccountScreen();
      case ProductListByCategoryScreen.name:
        Map<String, dynamic> args = setting.arguments as Map<String, dynamic>;
        widget = ProductListByCategoryScreen(
          categoryId: args['categoryId'],
          categoryName: args['categoryName'],
        );
      case ProductDetailsScreen.name:
        final String productId = setting.arguments as String;
        widget = ProductDetailsScreen(productId: productId);
    }
    return MaterialPageRoute(builder: (context) => widget);
  }
}
