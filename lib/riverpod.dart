import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hw6/products.dart'; // Ensure this has the Product class
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'riverpod.g.dart';

@riverpod
Future<List<Product>> getProducts(GetProductsRef ref) async {
  final response = await http.get(
    Uri.parse("https://api.escuelajs.co/api/v1/products"),
  );

  if (response.statusCode == 200) {
    final List<dynamic> data = jsonDecode(response.body);
    return data
        .map((p) => Product.fromJson(p as Map<String, dynamic>))
        .toList();
  } else {
    throw Exception("Failed to load products");
  }
}

@riverpod
Future<List<dynamic>> getCategories(GetCategoriesRef ref) async {
  final response = await http.get(
    Uri.parse("https://api.escuelajs.co/api/v1/categories"),
  );

  return jsonDecode(response.body);
}
