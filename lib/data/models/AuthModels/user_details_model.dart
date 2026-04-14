import 'dart:convert';

class ProfileModel {
  String name;
  String username;
  String bio;
  String imageUrl;
  int id;
  String location;
  String status;
  List<String> interests;

  ProfileModel({
    required this.name,
    required this.username,
    required this.bio,
    required this.imageUrl,
    required this.id,
    required this.location,
    required this.status,
    required this.interests,
  });

  factory ProfileModel.fromMap(Map<String, dynamic> map) {
    return ProfileModel(
      name: map["name"] ?? "",
      username: map["username"] ?? "",
      bio: map["bio"] ?? "",
      imageUrl: map["imageUrl"] ?? "",
      id: map["id"] ?? "",
      location: map["location"] ?? "",
      status: map["status"] ?? "",
      interests: map["interests"]
    );
  }
  Map<String, dynamic> toMap(ProfileModel card){
    return{
      "name": card.name,
      "username": card.username,
      "bio": card.bio,
      "imageUrl": card.imageUrl,
      "id": card.id,
      "location": card.location,
      "status": card.status,
      "interests": card.interests,
    };
  }
  factory ProfileModel.fromJson(String source){
    return ProfileModel.fromMap(jsonDecode(source));
  }

  String toJson(card){
    return jsonEncode(toMap(card));
  }
}
