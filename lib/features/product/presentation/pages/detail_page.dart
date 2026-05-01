import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../../domain/product_service.dart';
import '../../domain/product_model.dart';

class DetailPage extends StatelessWidget {
  final String productId;

  const DetailPage({
    super.key,
    required this.productId,
  });

  @override
  Widget build(BuildContext context) {
    final service = locator<ProductService>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Detail Produk',
        ),
      ),
      body: FutureBuilder<Product?>(
        future:
            service.fetchProductDetail(
          productId,
        ),
        builder:
            (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text(
                'Terjadi Error',
              ),
            );
          }

          if (!snapshot.hasData ||
              snapshot.data == null) {
            return const Center(
              child: Text(
                'Produk tidak ditemukan',
              ),
            );
          }

          final product =
              snapshot.data!;

          return Center(
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center,
              children: [
                Image.network(
                  product.thumbnail,
                  height: 150,
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  product.title,
                  style:
                      const TextStyle(
                    fontSize: 24,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  product.description,
                  textAlign:
                      TextAlign.center,
                ),
                const SizedBox(
                  height: 20,
                ),
                ElevatedButton(
                  onPressed: () =>
                      context.pop(),
                  child:
                      const Text(
                    'Kembali',
                  ),
                ),

                Image.network(
                  product.thumbnail,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(Icons.broken_image, size: 100);
                  },
                )
              ],
            ),
          );
        },
      ),
    );
  }
}