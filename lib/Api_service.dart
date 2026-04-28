import 'package:dio/dio.dart';
import 'package:untitled/get_model.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(baseUrl: ''));

  ApiService() {
  }

  Future<List<GetModel>> future(String name) async {
    final Response response = await _dio.get(
        'https://nominatim.openstreetmap.org/search',
        options: Options(headers: {'User_Agent': 'weather_app'}),
        queryParameters: {'q': name, 'format': 'json'}
    );
    List<GetModel>list = [];
    response.data.forEach((bloc) {
      list.add(GetModel.fromJson(bloc));
    });
    return list;
  }
}