import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqlit_auth/provider/auth_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    final provider= Provider.of<AuthProvider>(context,listen: false);
    provider.whereToGo(context);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      body: Center(
        child: CircleAvatar(
          backgroundColor: Colors.pinkAccent,
          radius: 30,
          child: Text("Hello"),
        ),
      ),
    ));
  }

}
