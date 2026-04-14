import 'package:dio/dio.dart';
import 'package:leli/config/ApiEndpoints/end_points.dart';
import 'package:leli/core/connection/networtInfo.dart';
import 'package:leli/core/tools/data_state.dart';
import 'package:leli/data/Dio/api_service.dart';

class ResetPasswordRepo {
  final NetworkInfo info;
  final ApiServices services;

  ResetPasswordRepo(this.info, this.services);

  Future<DataState> sendMail(String mail) async {
    try {
      if (!await info.hasConnected()) {
        return DataFailed(
          DioException(
            requestOptions: RequestOptions(path: ''),
            error: 'No internet connection',
          ),
        );
      }
      final result = await services.postRequest(
        EndPoints.reset,
        data: {'mail': mail},
      );
      return DataSuccess(result.data);
    } catch (e) {
      return DataFailed(
        DioException(
          requestOptions: RequestOptions(),
          error: 'Something went wrong ${e.toString()}',
        ),
      );
    }
  }

  Future<DataState> resetPassword({
    required String token,
    required String newPwd,
    required String confirmPwd
  }) async {
    try {
      if (!await info.hasConnected()) {
        return DataFailed(DioException(requestOptions: RequestOptions(path: ''),
            error: 'No internet connection'));
      }
      final result = await services.postRequestWithToken(
          EndPoints.forgetPwd, token,
          data: {'new_password': newPwd, 'confirm_password': confirmPwd});

      return DataSuccess(result.data);
    }catch(e){
      return DataFailed(DioException(requestOptions: RequestOptions(), error: e.toString()));
    }
  }
}
