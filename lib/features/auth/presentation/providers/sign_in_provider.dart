import 'package:ecom_craftybey/app/get_network_caller.dart';
import 'package:ecom_craftybey/app/urls.dart';
import 'package:ecom_craftybey/core/service/network_caller/network_response.dart';
import 'package:ecom_craftybey/features/auth/data/models/sign_in_params.dart';
import 'package:ecom_craftybey/features/auth/data/models/user_model.dart';
import 'package:flutter/material.dart';

import '../../../../app/providers/auth_controller.dart';

class SignInProvider extends ChangeNotifier{
  bool _signInInProgress=false;
  String? _errorMessage;
  bool get signInInProgress => _signInInProgress;
  String? get errorMessage => _errorMessage;

  Future<bool> signIn(SignInParams params)async{
    bool isSuccess=false;
    _signInInProgress=true;
    notifyListeners();

    final NetworkResponse response = await getNetworkCaller().postRequest(
      isFromLogin: true,
      Urls.signInUrl,
      body:params.toJson(),
    );
    if(response.isSuccess){
      isSuccess=true;
      _errorMessage=null;
      String token = response.body['data']['token'];
      UserModel userModel = UserModel.fromJson(response.body['data']['user']);
      await AuthController.saveUserData(token, userModel);
    }else{
      _errorMessage=response.errorMessage;
    }
    _signInInProgress=false;
    notifyListeners();
    return isSuccess;
    }

  }
