import 'package:ecom_craftybey/features/products/presentation/screens/product_details_screens.dart';
import 'package:ecom_craftybey/features/products/presentation/screens/product_list_by_category.dart';
import 'package:ecom_craftybey/features/shared/presention/presentation/main_nav_holder_screen.dart';
import 'package:ecom_craftybey/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:ecom_craftybey/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:ecom_craftybey/features/auth/presentation/screens/verify_otp_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../features/auth/presentation/screens/splash_screen.dart';


class AppRoutes {
  static Route<dynamic>? onGenerateRoute(RouteSettings setting) {
    Widget widget = SizedBox();
    switch (setting.name) {
      case SplashScreen.name:
        widget = SplashScreen();
      case SignInScreen.name:
        widget = SignInScreen();
      case SignUpScreen.name:
        widget = SignUpScreen();
      case VerifyOtpScreen.name:
        final email= setting.arguments as String;
        widget = VerifyOtpScreen(email:email,);
      case MainNavHolderScreen.name:
        widget = MainNavHolderScreen();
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
