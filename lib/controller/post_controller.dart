import 'package:check_dio/model/post_model.dart';
import 'package:check_dio/service/post_service.dart';
import 'package:flutter/material.dart';

class PostProvider extends ChangeNotifier{
  List<Post> posts=[];
  bool isLoading=false;

   Future<void> fetchPost() async{
    try{
    isLoading=true;
    notifyListeners();
    posts=await PostService().getPost();
   }catch(e){
     throw Exception('Failed to get the daata : $e');
   }
   finally{
    isLoading=false;
    notifyListeners();
   }
   }
  Future<void> addPost(Post post) async{
    final newPost=await PostService().createPost(post);
    posts.insert(0, newPost);
   }
  Future<void> patchPost(int id,Post post) async{
      final patchData=await PostService().updatePost(id, post);
      final index=posts.indexWhere((p)=>p.id==id);
      posts[index]=patchData;
   }
  Future<void> deletePost(int id) async{
    final success=await PostService().removePost(id);
    if(success){
      posts.removeWhere((p)=>p.id==id);
    }
  }
}