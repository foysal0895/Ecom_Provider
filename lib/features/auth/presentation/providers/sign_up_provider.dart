import 'package:ecom_craftybey/app/get_network_caller.dart';
import 'package:ecom_craftybey/app/urls.dart';
import 'package:ecom_craftybey/core/service/network_caller/network_response.dart';
import 'package:flutter/widgets.dart';

import '../../data/models/sign_up_params.dart';

class SignUpProvider extends ChangeNotifier{
  bool _signUpInProgress = false;
  bool get signUpInProgress => _signUpInProgress;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<bool> signUp(SignUpParams params)async{
    bool isSuccess = false;
    _signUpInProgress= true;
    notifyListeners();

    final NetworkResponse response = await getNetworkCaller().postRequest(Urls.signUpUrl,body: params.toJson());
   if(response.isSuccess){
     isSuccess = true;
     _errorMessage= null;
   }else{
     _errorMessage=response.errorMessage;
   }
   _signUpInProgress= false;
   notifyListeners();
   return isSuccess;


  }
}