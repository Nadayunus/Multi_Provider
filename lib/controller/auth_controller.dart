import 'package:check_dio/model/auth_model.dart';
import 'package:check_dio/service/auth_service.dart';
import 'package:flutter/material.dart';

// class AuthProvider extends ChangeNotifier{
//   List<User> users=[];
//   User? loggedUser;
//   bool isLodding=false;
//   Future<void> loggedIn(String username,String password) async{
//     try{
//       isLodding=true;
//       notifyListeners();
//       loggedUser=await AuthService().login(username, password);
//     }catch(e){
//       throw Exception('Failed to loggin $e');
//     }
//     isLodding=false;
//     notifyListeners();
//    }  
//   Future<void> tokenServe() async{
//     final token=await AuthService().getToken();
    
//   }
// }

class AuthProvider extends ChangeNotifier{
  List<Auth> users=[];
  Auth? loggedUser;
  bool isLoading=false;

  Future<void> login(String username,String password) async{
    try{
      isLoading=true;
      notifyListeners();
       loggedUser=await AuthService().login(username, password);
    }catch(e){
      throw Exception('Failed in login :$e');
    }
    isLoading=false;
    notifyListeners();
   }
  Future<bool> isLoggedIn() async{
    final check= await AuthService().checkToken();
    return check;
   }
  Future<String?> giveToken() async{
    return  await AuthService().getToken();
   }
  Future<void> getUsers() async{
    try{
      isLoading=true;
      notifyListeners();  
    }catch(e){
      throw Exception('Full of problem mahn $e');
    }
    isLoading=false;
    notifyListeners();
  }
}