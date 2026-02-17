import 'package:appquoran/feature/presentation/views/views_model/card_model.dart';
import 'package:dio/dio.dart';

class ApiService {
  final String baseurl = 'https://islamicapi.com/api/v1/prayer-time/';
  final String apikey = '4faZFiq63pCSXMvrmgh3bXnEJlF3qA6NV7TuEF59mOzNcmXV';
  final Dio dio;

  ApiService({required this.dio});

  Future<Map<String, dynamic>> getservice({required String point}) async {
    var response = await dio.get('$baseurl$point&api_key=$apikey');

    return response.data;
  }
}
