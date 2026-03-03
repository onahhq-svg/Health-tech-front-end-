class PostModel {
  String title;
  String content;
  int id;
  int comments;
  int likes;
  // Timestamp createAt;

  PostModel({
    required this.title,
    required this.content,
    required this.id,
    required this.comments,
    required this.likes,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      title: json["title"],
      content: json["content"],
      id: json["id"],
      comments: json["comments"],
      likes: json["likes"],
    );
  }

  Map<String, dynamic> toJson(PostModel card){
    return{
      "title": card.title,
      "content": card.content,
      "id": card.id,
      "comments": card.comments,
      "likes": card.likes,
    };
  }
}
