
import 'package:flutter/material.dart';
import 'package:store_app/core/routing/routes.dart';
import 'package:store_app/features/home/presentation/screens/home-screen.dart';
import 'package:store_app/features/login/views/login-screen.dart';

class AppRouter{
  Route? generateRoute(RouteSettings settings){
    switch(settings.name){
      case Routes.homescreen:
      return MaterialPageRoute(builder: (_)=>HomeScreen());
      case Routes.loginscreen:
      return MaterialPageRoute(builder: (_)=>LoginScreen());
      default:
      return MaterialPageRoute(
        builder: (_)=>
        Scaffold(
        body: Center(
          child: Text('No Route Found'),
        ),
      )
      );
    }
  }
}