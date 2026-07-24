import 'package:ecom_craftybey/app/crafty_bay_app.dart';
import 'package:ecom_craftybey/app/providers/auth_controller.dart';
import 'package:ecom_craftybey/core/service/network_caller/network_caller.dart';
import 'package:ecom_craftybey/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:flutter/cupertino.dart';

NetworkCaller getNetworkCaller (){
  return NetworkCaller(headers: ()=>{
    'content-type': 'application/json',
    if(AuthController.accessToken != null)
      'token':AuthController.accessToken!
  }, onUnauthorized: ()async{
    await AuthController.clearUserData();
    Navigator.pushNamed(CraftyBayApp.navigatorKey.currentContext!, SignUpScreen.name);
  });
}