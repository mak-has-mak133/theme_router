import 'package:api_http/presentation/app_router.dart';
import 'package:api_http/presentation/my_app_theme.dart';
import 'package:flutter/material.dart';
// ignore: unused_import
import 'package:go_router/go_router.dart';

void main(List<String> args) {
  runApp(const MyLogIn());
}

class MyLogIn extends StatelessWidget {
  const MyLogIn({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter,
      theme: MyAppTheme.lightTheme,
      darkTheme: MyAppTheme.darkTheme,

      debugShowCheckedModeBanner: false,
    );
  }
}
