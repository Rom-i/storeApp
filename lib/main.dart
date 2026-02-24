import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:store_app/core/routing/app-rout.dart';
import 'package:store_app/core/routing/routes.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  await prefs.reload();
  final String? token = prefs.getString('token');
  print('current token in main: $token');
  String startRoute;
  if (token != null&&token.isNotEmpty) {
    startRoute = Routes.homescreen;
    } else {
    startRoute = Routes.loginscreen;
  }
  
    runApp(MyApp(initialRoute: startRoute));
  }

class MyApp extends StatelessWidget {
  final String? initialRoute;
  const MyApp({super.key, this.initialRoute});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Store App',
      initialRoute: initialRoute,
      onGenerateRoute: AppRouter().generateRoute,
    );
  }
}
