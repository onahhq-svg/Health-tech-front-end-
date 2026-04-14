
import 'package:dio/dio.dart';
import 'package:leli/config/ApiEndpoints/end_points.dart';
import 'package:leli/data/Dio/api_service.dart';
import 'package:leli/data/models/postModels/post_model.dart';

class PostServices{

  final ApiServices apiServices;
  PostServices({
    required this.apiServices,
});

  Future<Response> getPosts() async {
    final response = await apiServices.getRequest(EndPoints.postUrl);

    // if(response.statusCode == 200) {
      return response;
    // }
    // else{
    //   throw Exception("Unable to saved post");
    // }
  }

}