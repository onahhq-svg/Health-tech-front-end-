
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:leli/data/repositories/post_repo.dart';

import '../../data/models/postModels/post_model.dart';

class PostProvider extends ChangeNotifier{

  final PostRepository postRepo;
  PostProvider(this.postRepo);

  List<PostModel> posts =[];
  bool loading = true;
  String? error;

  Future<void> allPosts() async {
    loading = true;
    error = null;
    notifyListeners();
    try{
      final post = await postRepo.getPosts();
      posts.add(post);
      loading = false;
    }catch(e){
      error = e.toString();
    }
    loading = false;
    notifyListeners();
  }

  final ImagePicker picker = ImagePicker();

  Future<File?> pickMedia(bool isVideo) async{
    XFile? file;

    if(isVideo){
      file = await picker.pickVideo(source: ImageSource.gallery);

    }else{
      file = await picker.pickImage(source: ImageSource.gallery);
    }

    if(file == null) return null;
    return File(file.path);
  }


}