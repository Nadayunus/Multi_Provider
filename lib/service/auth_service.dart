// import 'package:check_dio/model/auth_model.dart';
// import 'package:dio/dio.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class AuthService {
//   late Dio dio;
//   AuthService(){
//     dio=Dio(BaseOptions(
//       baseUrl: 'https://dummyjson.com',
//     ));
//    }

//    Future<User?> login(String username,String password)async{
//     final response=await dio.post('/auth/login',data: {'username':username,'password':password});
//     if(response.statusCode==200){
//       final user=User.fromJson(response.data);
//       final prefs=await SharedPreferences.getInstance();
//       prefs.setString('accessToken', user.token.toString());
//       return user;
//      }
//      return null;
//     }

//    Future<bool> isLoggedIn() async{
//       final prefs=await SharedPreferences.getInstance();
//       return prefs.containsKey('accessToken');
//    }

//   Future<String?> getToken() async{
//     final prefs=await SharedPreferences.getInstance();
//       prefs.getString('accessToken');
//       return null;
//   }

//   Future<void> logout() async{
//     final prefs=await SharedPreferences.getInstance();
//     prefs.remove('accessToken');
//   }
  
//    Future<List<User>> getUsers() async{
//     final response=await dio.get('/posts');
//     List data=response.data;
//     return data.map((p)=>User.fromJson(p)).toList();
//     }

  
// }

import 'dart:developer';

import 'package:check_dio/model/auth_model.dart';
import 'package:check_dio/model/user_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  late Dio dio;
  AuthService(){
     dio=Dio(BaseOptions(
      baseUrl: 'https://dummyjson.com'
     ));
  }
  Future<Auth?> login(String username,String password)async{
     final response=await dio.post('/auth/login',data: {'username':username,'password':password});
     if(response.statusCode==200){
      final user=Auth.fromJson(response.data);
      final prefs=await SharedPreferences.getInstance();
      prefs.setString('accessToken', user.token);
      log(user.token);
      return user;
     }
     return null;  
    }
  Future<bool> checkToken() async{
    final prefs=await SharedPreferences.getInstance();
     return prefs.containsKey('accessToken');
   }
  Future<String?> getToken() async{
    final prefs=await SharedPreferences.getInstance();
     final token=prefs.getString('accessToken');
     return token;
   }
  Future<void> logoutToken() async{
    final prefs=await SharedPreferences.getInstance();
    prefs.remove('accessToken');
   }
  Future<List<UserProfile>> getUsers() async{
    final response=await dio.get('/users');
    List data=response.data['users'];            
    log(response.data.toString());                                    //   REMEMBER
    return data.map((p)=> UserProfile.fromJson(p)).toList();
  }
}