import 'package:flutter/material.dart';
import 'package:flutter_beginner_submission_dicoding/routes/app_router.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRouter.login,
      routes: AppRouter.routes,
    );
  }
}
