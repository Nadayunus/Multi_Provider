class Post {
   final int id;
  final String title;
  final String body;
  Post({required this.title,required this.body, required this.id});

  factory Post.fromJson(Map<String,dynamic> json){
    return Post(
      title: json['title']?? '', 
      body: json['body'] ?? '',
      id: json['id'] ?? 0);
   }
  Map<String,dynamic> toJson(){
    return{
      'title':title,
      'body':body,
    };
  }
}