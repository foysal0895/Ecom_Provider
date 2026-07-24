import 'package:ecom_craftybey/app/urls.dart';
import 'package:ecom_craftybey/core/service/network_caller/network_response.dart';
import 'package:ecom_craftybey/features/cart/data/model/add_to_cart_params.dart';
import 'package:flutter/cupertino.dart';

import '../../../../app/get_network_caller.dart';

class AddToCartProvider extends ChangeNotifier{
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<bool>addToCart(AddToCartParams params)async{

    bool isSuccess = false;

    _isLoading = true;
    notifyListeners();

    final NetworkResponse response = await getNetworkCaller().postRequest(
      Urls.addToCartUrl,
      body:params.toJson(),

    );
    if(response.isSuccess){
      isSuccess = true;
      _errorMessage = null;
    }else{
      _errorMessage = response.errorMessage;
    }
    _isLoading=false;
    notifyListeners();
    return isSuccess;
  }

  }


