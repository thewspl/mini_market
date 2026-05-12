import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:http/http.dart' as http;
import '../models/product_model.dart';
class ProductService {
  static const String _baseUrl = 'https://wantapi.com/products.php';
  static const String _assetPath = 'assets/data/products.json';
  Future<List<Product>> fetchProducts() async {
    try {
      return await _loadFromAsset();
    } catch (_) {
      return await _fetchFromApi();
    }
  }
  Future<List<Product>> _loadFromAsset() async {
    final String jsonString = await rootBundle.loadString(_assetPath);
    return _parseProducts(jsonString);
  }
  Future<List<Product>> _fetchFromApi() async {
    try {
      final response = await http.get(
        Uri.parse(_baseUrl),
        headers: {
          'Accept': 'application/json',
        },
      ).timeout(
        const Duration(seconds: 15),
        onTimeout: () {
          throw Exception('Bağlantı zaman aşımına uğradı');
        },
      );
      if (response.statusCode == 200) {
        return _parseProducts(response.body);
      } else {
        throw Exception(
            'Sunucu hatası: ${response.statusCode} - ${response.reasonPhrase}');
      }
    } on FormatException {
      throw Exception('Veri formatı hatalı');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Beklenmeyen bir hata oluştu: $e');
    }
  }
  List<Product> _parseProducts(String jsonString) {
    final Map<String, dynamic> jsonData = json.decode(jsonString);
    if (jsonData['status'] == 'success' && jsonData['data'] != null) {
      final List<dynamic> productsJson = jsonData['data'] as List<dynamic>;
      return productsJson
          .map((item) => Product.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Veri formatı beklendiği gibi değil');
    }
  }
}
