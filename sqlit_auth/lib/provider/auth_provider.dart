import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqlit_auth/service/database_helper.dart';

class AuthProvider with ChangeNotifier{
  var nameController=TextEditingController();
  var emailController=TextEditingController();
  var passwordController=TextEditingController();
  var formKey=GlobalKey<FormState>();
  bool passwordStatus=false;
  var name="";
  var email="";

  //insert/signUp/register
  insertUser(BuildContext context)async{
    if(formKey.currentState!.validate()){
      final pref =await SharedPreferences.getInstance();
      pref.setBool("loginStatus", true);
      pref.setString("name", nameController.text.trim());
      pref.setString("email", emailController.text.trim());
      pref.setString("password", passwordController.text.trim());

      name=nameController.text.trim();
      email=emailController.text.trim();
      var newUser={
        "name":nameController.text.trim(),
        "email":emailController.text.trim(),
        "password":passwordController.text.trim(),
      };
      print("Inserting: $newUser");
      nameController.clear();
      emailController.clear();
      passwordController.clear();
      await DatabaseHelper.insertUser(newUser);

      Navigator.pushNamed(context, "home");
    }
    notifyListeners();
  }
  //matchUser/login
  matchUser(BuildContext context)async{
   final result= await DatabaseHelper.getUser(emailController.text.trim(), passwordController.text.trim());
    if(result.isNotEmpty){
      final user=result[0];
      name=user["name"].toString();
      email=user["email"].toString();
      
      final pref=await SharedPreferences.getInstance();
      pref.setBool("loginStatus", true);
      pref.setString("name", name);
      pref.setString("email", email);
      Navigator.pushReplacementNamed(context, "home");
    }
    else{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Invalid Email Or Password")));
    }
    notifyListeners();
  }

  //login
   whereToGo(BuildContext context)async {
    final pref=await SharedPreferences.getInstance();
    final loginStatus=pref.getBool("loginStatus")??false;
    Future.delayed(Duration(seconds: 3),(){
      if(loginStatus==true){
        Navigator.pushReplacementNamed(context, "home");
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Welcome To Home Page")));
      }
      else{
        Navigator.pushReplacementNamed(context, "signup");
      }
    });
    notifyListeners();
  }

  //logout
 logOut(BuildContext context) async {
  final pref=await SharedPreferences.getInstance();
  await pref.setBool("loginStatus", false);
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Logout Successfully")));
  Navigator.pushReplacementNamed(context, "signup");
  notifyListeners();
}

//hide&showPassword
 togglePasswordVisibility() async {
  passwordStatus=!passwordStatus;
  notifyListeners();
}
}