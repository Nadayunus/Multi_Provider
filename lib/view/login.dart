import 'package:check_dio/controller/auth_controller.dart';
import 'package:check_dio/view/home.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController usernameController=TextEditingController(text: 'emilys');
  TextEditingController passwordController=TextEditingController(text: 'emilyspass');
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('LOGIN'),centerTitle: true,backgroundColor: Colors.red,),
      body: Padding(padding: EdgeInsets.all(15),
      child: Center(
        child:Column(
          children: [
            TextField(
              controller: usernameController,
              decoration: InputDecoration(border: OutlineInputBorder(),labelText: 'username'),),
            SizedBox(height: 10,),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(border: OutlineInputBorder(),labelText: 'password'),),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: ()async{
                 final provider= Provider.of<AuthProvider>(context,listen: false);
                 await provider.login(usernameController.text, passwordController.text);
                 final isLogged= await provider.isLoggedIn();
                 if(isLogged){
                  Navigator.pushReplacement( context,MaterialPageRoute(builder: (context) => const HomeScreen()),);
                 }
                 else{
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login failed, try agin')));
                 }
            }, child: Text('Login'))
          ],
        ) ,
      ),),
    );
  }
}