import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/auth_provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<AuthProvider>(context);
    return SafeArea(child: Scaffold(
      body: Form(
        key: provider.formKey,
        child: Column(
          spacing: 5,
          children: [
            Center(
              child: Text("Welcome To SignUp"),
            ),
            TextFormField(
              controller: provider.nameController,
              decoration: InputDecoration(hintText: "Enter Your Name",suffixIcon: Icon(Icons.person),border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),
             validator: (value) {
                if(value!.isEmpty){
                  return "Please Enter Your Name";
                }
                else{
                  return null;
                }
             },
            ),
            TextFormField(
              controller: provider.emailController,
              decoration: InputDecoration(hintText: "Enter Your Email",suffixIcon:Icon(Icons.email),border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))),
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
              provider.insertUser(context);
            }, child: Text("Sign Up",style: TextStyle(color: Colors.black),)),
            Text.rich(
                TextSpan(
                    text: "Already have an account?",style: TextStyle(color: Colors.black),
                    children: [
                      TextSpan(text: "Login",style: TextStyle(color: Colors.blue),recognizer: TapGestureRecognizer()..onTap=(){
                        Navigator.pushNamed(context, "login");
                })]
                )
            )
          ],
        ),
      ),
    ));
  }
}
