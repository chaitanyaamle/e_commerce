import 'dart:io';

import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../features/cart/presentation/bloc/cart_bloc.dart';
import '../../features/checkout/data/repositories/order_repository_impl.dart';
import '../../features/checkout/domain/repositories/order_repository.dart';
import '../../features/checkout/domain/usecases/place_order.dart';
import '../../features/checkout/presentation/bloc/checkout_bloc.dart';
import '../../features/products/data/datasources/product_remote_data_source.dart';
import '../../features/products/data/repositories/product_repository_impl.dart';
import '../../features/products/domain/repositories/product_repository.dart';
import '../../features/products/domain/usecases/get_products.dart';
import '../../features/products/presentation/bloc/product_bloc.dart';
import '../constants/api_constants.dart';

final GetIt sl = GetIt.instance;

Future<void> initDependencies({Dio? dio}) async {
  await sl.reset();

  sl.registerLazySingleton<Dio>(
    () =>
        dio ??
        Dio(
          BaseOptions(
            baseUrl: ApiConstants.baseUrl,
            headers: const {HttpHeaders.acceptHeader: 'application/json'},
          ),
        ),
  );

  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(dio: sl()),
  );

  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<OrderRepository>(() => const OrderRepositoryImpl());

  sl.registerLazySingleton(() => GetProducts(sl()));
  sl.registerLazySingleton(() => PlaceOrder(sl()));

  sl.registerFactory(() => ProductBloc(getProducts: sl()));
  sl.registerFactory(() => CartBloc());
  sl.registerFactory(() => CheckoutBloc(placeOrder: sl()));
}
