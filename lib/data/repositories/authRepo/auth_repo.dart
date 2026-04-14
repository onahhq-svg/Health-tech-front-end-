
import 'package:dio/dio.dart';
import 'package:leli/config/ApiEndpoints/end_points.dart';
import 'package:leli/core/connection/networtInfo.dart';
import 'package:leli/core/tools/data_state.dart';
import 'package:leli/data/Dio/api_service.dart';
import 'package:leli/data/models/AuthModels/sign_model.dart';

class AuthRepository {

  final ApiServices apiServices;
  final NetworkInfo networkInfo;
  AuthRepository(this.apiServices, this.networkInfo);

  Future<DataState> registerUser({
    required String name,
    required String mail,
    required String password,
    required String confirmPwd,

}) async {
  try{
    if(!await networkInfo.hasConnected()){
      return DataFailed(DioException(requestOptions: RequestOptions(path: ''), error: 'No internet connection'));
    }
      final result = await apiServices.postRequest(EndPoints.signUp, data: {
        'fullName': name,
        'mail': mail,
        'password': password,
        'confirmPwd': confirmPwd,
      
      });
      return DataSuccess(AuthModel.fromJson(result.data));
      }catch(e){
        return DataFailed(DioException(requestOptions: RequestOptions(path: ''), error: e.toString));
      }
  }

  Future<DataState> loginUser({
    required String mail,
    required String password,
  }) async {
    try{
      if(! await networkInfo.hasConnected()){
        return DataFailed(DioException(requestOptions: RequestOptions(path: ''), error: 'No internet connection'));
      }
    final result = await apiServices.postRequest(EndPoints.login, data: {
      'mail': mail,
      'password': password,
    });
    return DataSuccess(AuthModel.fromJson(result.data));
  }on DioException catch(e){
    return DataFailed(DioException(requestOptions: RequestOptions(path: ''), error: e.toString()));
  }
  }
}