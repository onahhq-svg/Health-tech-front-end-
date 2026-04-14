
import 'package:dio/dio.dart';

import '../../config/ApiEndpoints/end_points.dart';

class DioClient{

  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: EndPoints.baseUrl,
      receiveTimeout: Duration(seconds: 10),
      connectTimeout: Duration(seconds: 10),
    )
  );

  // Future<>

}