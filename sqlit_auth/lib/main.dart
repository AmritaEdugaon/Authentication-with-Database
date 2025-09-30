import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqlit_auth/provider/auth_provider.dart';
import 'package:sqlit_auth/screen/signup_screen.dart';
import 'package:sqlit_auth/screen/splash_screen.dart';
import 'screen/home_screen.dart';
import 'screen/login_screen.dart';

void main(){
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (context) => AuthProvider(),)
  ],child: MyApp()));
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:SplashScreen(),
      debugShowCheckedModeBanner: false,
      routes: {
        "login":(context)=>LoginScreen(),
        "signup":(context)=>SignupScreen(),
        "home":(context)=>HomeScreen(),
      },
    );
  }
}
