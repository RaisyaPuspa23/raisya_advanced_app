import 'package:get_it/get_it.dart';
import '../../features/product/data/product_repository.dart';
import '../../features/product/domain/product_service.dart';
import '../../features/product/bloc/product_cubit.dart';

final locator = GetIt.instance;

void setupLocator() {
  locator.registerLazySingleton<ProductRepository>(
    () => ProductRepository(),
  );

  locator.registerFactory<ProductService>(
    () => ProductService(locator()),
  );

  locator.registerFactory<ProductCubit>(
  () => ProductCubit(
    locator<ProductService>(),
  ),
);
}
