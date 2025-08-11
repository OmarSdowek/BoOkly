import 'package:bookly/core/network/end_point.dart';
import 'package:dio/dio.dart';

class ApiService {
  final  Dio? _dio;
  CancelToken cancelToken = CancelToken();

 ApiService(this._dio);



 Future getData(
      {required String endPoint, required Map<String, dynamic> query}) async {
    try {
      cancelToken.cancel();
      cancelToken = CancelToken();
      final response = await _dio!.get("${EndPoint.baseURl}${EndPoint.endPoint}", queryParameters: query);
      return response.data;
    } on DioException catch (e) {
      if (cancelToken.isCancelled)
        print("تم الغاء الطلب السابق");
      else {
        print("Dio error is ${e.message}");
      }
    } catch (e) {
      print("unExcepted error $e");
    }
  }
}
