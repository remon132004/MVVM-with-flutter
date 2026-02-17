import 'package:dio/dio.dart';
import 'package:goldy/core/networking/api_constants.dart';

class DioHelper {
  static late Dio dio;

  static init() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.basUrl,
        receiveDataWhenStatusError: true,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        headers: {'Accept': 'application/json','User-Agent':'Remon/5.0'},
      ),
    );
  }

  static Future<Response> getData(
      {required String endPoint, Map<String, dynamic>?QueryParameters,String?token})async{
    final res =await dio.get(endPoint,queryParameters: QueryParameters);
    return res;
  }
}
