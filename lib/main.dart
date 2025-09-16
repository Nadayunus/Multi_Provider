import 'package:check_dio/controller/auth_controller.dart';
import 'package:check_dio/controller/post_controller.dart';
import 'package:check_dio/view/login.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main(){
    runApp(
      MultiProvider(providers: 
      [
        ChangeNotifierProvider(create: (context)=>AuthProvider()),
        ChangeNotifierProvider(create: (context)=>PostProvider()),
       
      ],
      child: const MyApp(),)
    );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Login(),
    );
  }
}