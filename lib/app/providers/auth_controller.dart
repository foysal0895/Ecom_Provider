import 'dart:convert';

import 'package:ecom_craftybey/features/auth/data/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController {
  static final String _accessTokenKey = 'access-Token';
  static final String _userKey = 'user';

  static String? accessToken;
  static UserModel? user;

  static Future<void> saveUserData(String token, UserModel userModel) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setString(_accessTokenKey, token);
    sharedPreferences.setString(_userKey, jsonEncode(userModel.toJson()));

    accessToken = token;
    user = userModel;
  }

  static Future<void> getUserData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    accessToken = sharedPreferences.getString(_accessTokenKey);
    user = UserModel.fromJson(
      jsonDecode(sharedPreferences.getString(_userKey)!),
    );
  }
  static Future<bool> isLoggedIn()async{
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString(_accessTokenKey) != null;
  }
  static Future<void> clearUserData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.remove(_accessTokenKey);
    sharedPreferences.remove(_userKey);
  }
}
