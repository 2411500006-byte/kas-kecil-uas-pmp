import 'package:dio/dio.dart';
import '../models/product_model.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://dummyjson.com',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));

  // Future: satu kali request lalu selesai
  Future<List<ProductModel>> getProducts() async {
    final res = await _dio.get('/products', queryParameters: {'limit': 20});
    final list = res.data['products'] as List;
    return list.map((e) => ProductModel.fromJson(e)).toList();
  }
}