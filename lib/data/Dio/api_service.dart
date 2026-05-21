import 'package:dio/dio.dart';
import 'package:leli/data/Dio/api_file.dart';

class ApiServices {
  final Dio dio = DioClient.dio;

  //Get request for all request in the app through API
  Future<Response> getRequest(
    String endPoints, {
    Map<String, dynamic>? queryParameter,
  }) async {
    Response response = await dio.get(
      endPoints,
      queryParameters: queryParameter,
    );

    return response.data;
  }

  //Post request
  Future<Response> postRequest(
    String endPoints, {
    Map<String, dynamic>? data,
  }) async {
    final response = dio.post(
      endPoints,
      data: data,
      options: Options(headers: {'Accept': 'Application/json'}),
    );
    return response;
  }

  Future<Response> postRequestWithToken(
    String endPoints,
    String token, {
    Map<String, dynamic>? data,
  }) async {
    final response = dio.post(
      endPoints,
      data: data,
      options: Options(
        headers: {
          'Content-Type': 'Application/json',
          'authorization': 'bearer $token',
        },
      ),
    );
    return response;
  }
}
