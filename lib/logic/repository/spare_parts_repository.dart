import 'package:http/http.dart' as http;
import 'dart:convert';

class SparePartsRepository {
  final String baseUrl;

  SparePartsRepository({required this.baseUrl});

  Future<Map<String, dynamic>> getCategories() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/spare-parts/categories'),
        headers: {'Accept': 'application/json'},
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load categories');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<Map<String, dynamic>> getSpareParts({
    String? search,
    String? category,
    String? condition,
    double? minPrice,
    double? maxPrice,
    int page = 1,
  }) async {
    try {
      final queryParams = <String, String>{
        'page': page.toString(),
      };

      if (search != null && search.isNotEmpty) {
        queryParams['search'] = search;
      }
      if (category != null && category.isNotEmpty) {
        queryParams['category'] = category;
      }
      if (condition != null && condition.isNotEmpty) {
        queryParams['condition'] = condition;
      }
      if (minPrice != null) {
        queryParams['min_price'] = minPrice.toString();
      }
      if (maxPrice != null) {
        queryParams['max_price'] = maxPrice.toString();
      }

      final uri = Uri.parse('$baseUrl/spare-parts').replace(
        queryParameters: queryParams,
      );

      final response = await http.get(
        uri,
        headers: {'Accept': 'application/json'},
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load spare parts');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<Map<String, dynamic>> getSparePartDetails(String slug) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/spare-parts/$slug'),
        headers: {'Accept': 'application/json'},
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load spare part details');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
