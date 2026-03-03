
import 'package:leli/data/models/postModels/post_model.dart';
import 'package:leli/data/services/postServices/post_services.dart';

class PostRepository{

  final PostServices postServices;
  PostRepository(this.postServices);

  Future<PostModel> getPosts() async {

    final response = await postServices.getPosts();
    if(response.statusCode == 200) {
      return PostModel.fromJson(response.data);
    }else {
      throw Exception('Unable to upload post');
    }
  }

}