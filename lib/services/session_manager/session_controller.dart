import 'dart:convert';

import 'package:bloc_mvvm/model/user.dart';
import 'package:bloc_mvvm/storage/local_storage.dart';
import 'package:flutter/foundation.dart';

//singleton pattern

class SessionController{
  static final SessionController _sessionController=SessionController._internal();

  late LocalStorage localStorage=LocalStorage();

  UserModel userModel=UserModel();
  bool? isLogin;

  SessionController._internal(){
    isLogin=false;
  }

  factory SessionController(){
    return _sessionController;
  }
  Future<void> saveUserInPreference(dynamic user)async{
    localStorage.setValue("user", jsonEncode(user));
    localStorage.setValue("isLogin", "true");
  }

  Future<void> getUserFromPreference()async{
    try{
      var userData=await localStorage.getValue("user");
      var isLogin=await localStorage.getValue("isLogin");
      if(userData.isNotEmpty){
        // userModel now globally accessible
        SessionController().userModel=UserModel.fromJson(jsonDecode(userData));
      }
        SessionController().isLogin=isLogin=='true'? true:false;
    }catch(e){
      debugPrint(e.toString());
    }
  }

}