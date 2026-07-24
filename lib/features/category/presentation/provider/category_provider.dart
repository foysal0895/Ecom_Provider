import 'package:ecom_craftybey/app/get_network_caller.dart';
import 'package:ecom_craftybey/app/urls.dart';
import 'package:ecom_craftybey/core/service/network_caller/network_response.dart';
import 'package:flutter/cupertino.dart';

import '../../data/models/category_model.dart';

class CategoryListProvider extends ChangeNotifier{

  final int _categoryPerPage = 32;

  bool _isInitialLoading = false;
  bool _isLoadingMore = false;
  String? _errorMessage;

  int? _lastPage;
  int _currentPage=0;

  final List<CategoryModel> _categoriesList = [];

  bool get isInitialLoading => _isInitialLoading;
  bool get isLoadingMore => _isLoadingMore;
  String? get errorMessage => _errorMessage;
  List<CategoryModel> get categoriesList => _categoriesList;

  Future<bool>getCategories()async{
    bool isSuccess = false;

    if(_currentPage == 0 || (_lastPage !=null && _currentPage<_lastPage!)){
      _currentPage++;
    }else{
      return false;
    }
    if(_currentPage == 1){
      _isInitialLoading = true;
    }else{
      _isLoadingMore = true;
    }
    notifyListeners();

    final NetworkResponse response = await getNetworkCaller().getRequest(
      Urls.categoryListUrl(_currentPage,_categoryPerPage)
    );
    if(response.isSuccess){
      List<CategoryModel>list=[];
      for(Map<String, dynamic> jsonData in response.body['data']['results']){
        list.add(CategoryModel.fromJson(jsonData));
      }
      _categoriesList.addAll(list);
      _lastPage = response.body['data']['last_page'];
      isSuccess = true;
    }else{
      _errorMessage = response.errorMessage;
    }
    if(_currentPage==1){
      _isInitialLoading = false;
    }else{
      _isLoadingMore = false;
    }
    notifyListeners();


    return isSuccess;
  }

void refreshCategoryList(){
    _currentPage=0;
    _categoriesList.clear();
    notifyListeners();
    getCategories();
  }
bool get isLoading => _isInitialLoading || _isLoadingMore;
}