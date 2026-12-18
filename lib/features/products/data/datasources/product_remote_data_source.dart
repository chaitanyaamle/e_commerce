import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/product_model.dart';

List<ProductModel> parseProductsJson(String responseBody) {
  final decoded = jsonDecode(responseBody) as List<dynamic>;
  return parseProductsList(decoded);
}

List<ProductModel> parseProductsList(List<dynamic> decoded) {
  return decoded
      .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
      .toList();
}

abstract interface class ProductRemoteDataSource {
  Future<List<ProductModel>> fetchProducts();
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  const ProductRemoteDataSourceImpl({required this._dio});

  final Dio _dio;

  @override
  Future<List<ProductModel>> fetchProducts() async {
    try {
      final response = await _dio.get<dynamic>(ApiConstants.productsPath);

      if (response.statusCode == HttpStatus.ok && response.data != null) {
        final data = response.data;
        if (data is List<dynamic>) {
          return await compute(parseProductsList, data);
        }
        if (data is String) {
          return await compute(parseProductsJson, data);
        }
      }
      throw ServerException(
        'Failed to fetch products (HTTP ${response.statusCode}).',
      );
    } on DioException catch (error) {
      final statusCode = error.response?.statusCode;
      if (statusCode != null) {
        throw ServerException('Failed to fetch products (HTTP $statusCode).');
      }
      throw ServerException('Network error: ${error.message ?? error}');
    } on ServerException {
      rethrow;
    } catch (error) {
      throw ServerException('Network error: $error');
    }
  }
}
