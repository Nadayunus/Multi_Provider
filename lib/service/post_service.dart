import 'dart:math';

import 'package:check_dio/model/post_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PostService {
  late Dio dio;
  PostService(){
     dio=Dio(BaseOptions(
      baseUrl: 'https://dummyjson.com',
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 15),
      headers: {'Content-Type': 'application/json'}
     ));
     dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async{
        final prefs=await SharedPreferences.getInstance();
        final token=prefs.getString('accessToken');
        options.headers['Authorization']='Bearer $token';
        return handler.next(options);
      },
     ));
  }

  Future<List<Post>> getPost() async{
    final response=await dio.get('/posts');
    List data=response.data['posts'];
    log(response.data);
    return data.map((p)=>Post.fromJson(p)).toList();
   }
  Future<Post> createPost(Post post) async{
    final response=await dio.post('/posts',data:post.toJson() );
    return Post.fromJson(response.data);
   }
  Future<Post> updatePost(int id, Post post) async{
    final response=await dio.patch('/posts/$id');
    return Post.fromJson(response.data);
   }
  Future<bool> removePost(int id) async{
    final response=await dio.delete('/posts/$id');
    return response.statusCode==200;
  }
}