import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<AuthProvider>(context);
    return SafeArea(child: Scaffold(
      body: Column(
        spacing: 5,
        children: [
          Center(
            child: Text("Welcome To Login"),
          ),
          TextFormField(
            controller:provider.nameController ,
            decoration: InputDecoration(hintText: "Enter Your Email",suffixIcon: Icon(Icons.email),border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),
            validator: (value) {
              if(value!.isEmpty){
                return "Please Enter Your Email";
              }
              else if(!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)){
                return "Please Enter Valid Email";
              }
              else{
                return null;
              }
            },
          ),
          TextFormField(
            obscureText: !provider.passwordStatus,
            controller: provider.passwordController,
            decoration: InputDecoration(hintText: "Enter Your Password",
                suffixIcon: IconButton(
                  icon: Icon(
                    provider.passwordStatus
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                  onPressed: () {
                    provider.togglePasswordVisibility();
                  },
                ),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),
            validator: (value) {
              if(value!.isEmpty){
                return "Please Enter Your Password";
              }
              else{
                return null;
              }
            },
          ),
          ElevatedButton(onPressed: () {
            provider.matchUser(context);
          }, child: Text("Login",style: TextStyle(color: Colors.black),)),
          Text.rich(
              TextSpan(
              text: "Don't have an account?",style: TextStyle(color: Colors.black),
              children: [
                TextSpan(text: "Sign Up",style: TextStyle(color: Colors.blue),recognizer: TapGestureRecognizer()..onTap=(){
                  Navigator.pushNamed(context, "signup");
              })
              ]
          ))
        ],
      ),
    ));
  }
}
