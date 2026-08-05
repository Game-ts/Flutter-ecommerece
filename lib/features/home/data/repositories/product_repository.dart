import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:fake_store_app/core/constants/api_constants.dart';
import 'package:fake_store_app/features/home/data/models/product_model.dart';

class ProductRepository {
  final http.Client _client;

  ProductRepository({http.Client? client}) : _client = client ?? http.Client();

  Future<List<Product>> fetchAllProducts() async {
    try {
      final response = await _client.get(Uri.parse('${ApiConstants.baseUrl}/products'));
      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return Product.fromJsonList(jsonList);
      } else {
        throw Exception('Failed to load products. Status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching products: $e');
    }
  }

  Future<List<Product>> fetchProductsByCategory(String category) async {
    try {
      final response = await _client.get(Uri.parse('${ApiConstants.baseUrl}/products/category/$category'));
      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return Product.fromJsonList(jsonList);
      } else {
        throw Exception('Failed to load products for category $category. Status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching products by category: $e');
    }
  }

  Future<Product> fetchProductById(int id) async {
    try {
      final response = await _client.get(Uri.parse('${ApiConstants.baseUrl}/products/$id'));
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonMap = json.decode(response.body);
        return Product.fromJson(jsonMap);
      } else {
        throw Exception('Failed to load product. Status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching product by id: $e');
    }
  }

  Future<List<String>> fetchCategories() async {
    try {
      final response = await _client.get(Uri.parse('${ApiConstants.baseUrl}/products/categories'));
      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((e) => e.toString()).toList();
      } else {
        throw Exception('Failed to load categories. Status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching categories: $e');
    }
  }
}
