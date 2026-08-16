import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/product.dart';

class ProductService {
  static const String baseUrl = 'https://dummyjson.com';

  Future<List<Product>> getAllProducts() async {
    final response = await http.get(
      Uri.parse('$baseUrl/products'),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData =
          json.decode(response.body);

      final List<dynamic> data = jsonData['products'];

      return data
          .map((item) => Product.fromJson(item))
          .toList();
    } else {
      throw Exception(
        'Failed to load products: ${response.statusCode}',
      );
    }
  }
}