import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class ApiClient {
  final Dio dio;
  final Logger logger = Logger(); // Alat cetak log keren

  ApiClient() : dio = Dio() {
    // 1. Konfigurasi Dasar (Global)
    dio.options.baseUrl = 'https://fakestoreapi.com'; // API publik gratis
    dio.options.connectTimeout = const Duration(seconds: 10); // Maks 10 detik
    dio.options.receiveTimeout = const Duration(seconds: 10);

    // 2. Menambahkan Interceptor (Satpam)
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          logger.i('🌐 MENGIRIM REQUEST: [${options.method}] ${options.uri}');
          // Tempat menambahkan token jika dibutuhkan
          return handler.next(options);
        },
        onResponse: (response, handler) {
          logger.i(
              '✅ BERHASIL [${response.statusCode}]: ${response.requestOptions.uri}');
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          logger.e(
              '❌ ERROR [${e.response?.statusCode}]: ${e.requestOptions.uri}');
          logger.e('PESAN: ${e.message}');
          return handler.next(e);
        },
      ),
    );
  }
}