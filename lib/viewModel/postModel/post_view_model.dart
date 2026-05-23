
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:leli/data/models/AuthModels/user_details_model.dart';
import 'package:leli/data/models/prof_model.dart';
import 'package:leli/data/repositories/post_repo.dart';

import '../../data/models/postModels/post_model.dart';
import '../../view/homeView/widgets/shared_widget.dart';

class PostProvider extends ChangeNotifier{

  final PostRepository postRepo;
  PostProvider(this.postRepo);

  List<PostModel> posts =[];
  bool loading = true;
  String? error;

  String _filter = 'All';
  String _search = '';
  final filters = ['All', 'Cardiologist', 'Nutritionist', 'Psychiatrist', 'Pediatrician', 'Dermatologist'];

  String get search => _search;
  String get filter => _filter;

  List<ProfModel> get filtered => kProfessionals.where((p) {
    final matchSearch = p.name.toString().toLowerCase().contains(_search.toLowerCase()) ||
        p.speciality.toString().toLowerCase().contains(_search.toLowerCase());
    final matchFilter = _filter == 'All' ||
        p.speciality.toString().contains(_filter);
    return matchSearch && matchFilter;
  }).toList();

  void searchProf(String value ){
    _search = value;
    notifyListeners();
  }
  void selectSpec(int index){
    _filter = filters[index];
    notifyListeners();
  }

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