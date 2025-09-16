
import 'package:check_dio/controller/post_controller.dart';
import 'package:check_dio/model/post_model.dart';
import 'package:check_dio/service/post_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState(){
    // TODO: implement initState
    Future.delayed(Duration.zero,(){
      PostService().getPost();
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final provider=Provider.of<PostProvider>(context,listen: false);
    return Scaffold(
      appBar: AppBar(title: Text('HOME'),centerTitle: true,backgroundColor: Colors.greenAccent,),
      body: Padding(
        padding: const EdgeInsets.only(left: 50),
        child: ListView.builder(
           itemCount: provider.posts.length,
           itemBuilder: (context, index) {
              final data=provider.posts[index];
              return ListTile(
                title: Text(data.title),
                trailing:IconButton(onPressed: (){provider.patchPost(data.id, data.title as Post);}, icon: Icon(Icons.note_add)),
                leading: IconButton(onPressed: (){provider.deletePost(data.id);}, icon: Icon(Icons.delete,color: Colors.red,)),
              );
            },)
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){showTask(context);},child: Icon(Icons.add),),
    );
  }
  Future<void> showTask(BuildContext context) async {
    TextEditingController titleController = TextEditingController();
    TextEditingController bodyController = TextEditingController();
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add Data'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'title',
                )
              ),
              SizedBox(height: 10),
              TextField(
                controller: bodyController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'body',
                ),
              ),
              SizedBox(height: 13),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
             final controller=context.read<PostProvider>();
             final save=Post(title: titleController.text, body: bodyController.text, id: 0);
              controller.addPost(save);
              Navigator.pop(context);
            },
            child: Text('Add'),
          ),
        ],
      ),
    );
  }
}