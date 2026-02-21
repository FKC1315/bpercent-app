import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product.dart';

class ProductService {
  static const String _url =
      'https://raw.githubusercontent.com/FKC1315/bpercent-data/main/products.json';
  static const String _cacheKey = 'cached_products';

  Future<List<Product>> fetchProducts() async {
    try {
      final response = await http.get(Uri.parse(_url));
      if (response.statusCode == 200) {
        // Sauvegarder en cache
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_cacheKey, response.body);

        final List data = json.decode(response.body);
        return data.map((p) => Product.fromJson(p)).toList();
      } else {
        return await _loadFromCache();
      }
    } catch (e) {
      return await _loadFromCache();
    }
  }

  Future<List<Product>> _loadFromCache() async {
    final prefs = await SharedPreferences.getInstance();
    final cached = prefs.getString(_cacheKey);
    if (cached != null) {
      final data = json.decode(cached);
      return (data['products'] as List)
          .map((p) => Product.fromJson(p))
          .toList();
    }
    return [];
  }
}
