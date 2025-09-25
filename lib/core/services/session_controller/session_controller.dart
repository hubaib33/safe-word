import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:safe_word/core/services/storage/local_storage.dart';

import '../../entities/user_model.dart';

class SessionController {
  static final SessionController _sessionController =
      SessionController._interval();
  LocalStorage localStorage = LocalStorage();
  Data userModel = Data();
  bool? isLogin;

  SessionController._interval() {
    isLogin = false;
  }

  factory SessionController() {
    return _sessionController;
  }
  
  Future<void> saveUserPrefrence(dynamic user) async {
    await localStorage.setValue("token", jsonEncode(user));
    await localStorage.setValue("isLogin", "true");
  }

  Future<void> getUserPrefrences() async {
    try {
      var userData = await localStorage.realValue("token");
      var isLogin = await localStorage.realValue("isLogin");

      if (userData != null) {
        SessionController().userModel = Data.fromJson(jsonDecode(userData));
      }
      SessionController().isLogin = isLogin == "true" ? true : false;
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> removeUserPreference() async {
    await localStorage.clearValue("token");
    await localStorage.setValue("isLogin", "false");
  }

  Future<void> updateUser(dynamic user) async {
    await localStorage.setValue("token", jsonEncode(user));
  }
}
