import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:sqlight_demo/model/product_model.dart';

class ApiRepository {
  Dio dio = Dio();

  Future<List<ProductElement>> loadProduct({required int skip, required int limit}) async {
    final url = "https://dummyjson.com/products";

    final res = await dio.get(url, queryParameters: {"skip": skip, "limit": limit});

    if (res.statusCode == 200) {
      final data = res.data;
      final List product = data["products"];

      print("products:::${product}");

      return product.map((e) => ProductElement.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }
}
