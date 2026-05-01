import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../domain/product_model.dart';

class ProductRepository {
  final Dio dio = DioClient().dio;

  Future<List<Product>> fetchProducts() async {
    try {
      final response =
          await dio.get('/products');

      final List<dynamic> products =
          response.data['products'];

      return products
          .map<Product>(
            (json) => Product.fromJson(json),
          )
          .toList();
    } catch (e) {
      throw Exception(
        'Gagal mengambil data produk',
      );
    }
  }
}