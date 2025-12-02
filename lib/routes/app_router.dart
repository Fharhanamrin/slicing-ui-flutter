import 'package:flutter/material.dart';
import 'package:flutter_beginner_submission_dicoding/pages/home.dart';
import 'package:flutter_beginner_submission_dicoding/pages/login.dart';
import 'package:flutter_beginner_submission_dicoding/pages/profile.dart';
import 'package:flutter_beginner_submission_dicoding/pages/setting.dart';
import 'package:flutter_beginner_submission_dicoding/pages/sidemenu.dart';
import 'package:flutter_beginner_submission_dicoding/pages/storage.dart';

class AppRouter {
  static const String login = '/';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String setting = '/setting';
  static const String sidemenu = '/sidemenu';
  static const String storage = '/storage';

  static Map<String, WidgetBuilder> routes = {
    login: (context) => Login(),
    home: (context) => Home(),
    profile: (context) => Profile(),
    setting: (context) => Setting(),
    sidemenu: (context) => SideMenu(),
    storage: (context) => Storage(),
  };
}
