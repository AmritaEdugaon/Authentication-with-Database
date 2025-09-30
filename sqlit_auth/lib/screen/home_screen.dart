import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/auth_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<AuthProvider>(context);
    return SafeArea(child: Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Home Page")),
        actions: [
          PopupMenuButton(itemBuilder: (context) => [
            PopupMenuItem(child: TextButton(onPressed: () {
             showDialog(context: context, builder: (context) {
               return AlertDialog(
                 title: Text("Are You Sure To Logout?"),
                 actions: [
                   TextButton(onPressed: () {
                     provider.logOut(context);
                   }, child: Text("Yes")),
                   TextButton(onPressed: () {
                     Navigator.pop(context);
                   }, child: Text("No"),)]
               );
             },);
            }, child: Icon(Icons.logout,color: Colors.black,)))
          ],)
        ],
      ),
      body:Column(
        children: [
          Card(child: ListTile(
            title: Text("Name:${provider.name}"),
            subtitle: Text("Email:${provider.email}"),
          ),
          ),
        ],
      ),
    ));
  }
}
