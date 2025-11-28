import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../data/model/pre_order/pre_order_car_model.dart';
import '../../data/model/pre_order/pre_order_request_model.dart';

class PreOrderRepository {
  final String baseUrl;
  final http.Client client;

  PreOrderRepository({
    this.baseUrl = 'https://blackdiamondcar.com/api',
    http.Client? client,
  }) : client = client ?? http.Client();

  Future<List<PreOrderCarModel>> getPreOrderCars({
    int page = 1,
    String? searchQuery,
    String? model,
    String? condition,
    int? year,
    double? minMileage,
    double? maxMileage,
  }) async {
    try {
      // Build query parameters
      final queryParams = <String, String>{
        'page': page.toString(),
        if (searchQuery != null && searchQuery.isNotEmpty) 'search': searchQuery,
        if (model != null && model.isNotEmpty) 'model': model,
        if (condition != null && condition.isNotEmpty) 'condition': condition,
        if (year != null) 'year': year.toString(),
        if (minMileage != null) 'min_mileage': minMileage.toString(),
        if (maxMileage != null) 'max_mileage': maxMileage.toString(),
      };

      final uri = Uri.parse('$baseUrl/api/pre-order-cars').replace(
        queryParameters: queryParams,
      );

      final response = await client.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> carsJson = data['data'] ?? data['cars'] ?? [];
        return carsJson.map((json) => PreOrderCarModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load pre-order cars: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching pre-order cars: $e');
    }
  }

  Future<void> submitPreOrder(PreOrderRequestModel request) async {
    try {
      final uri = Uri.parse('$baseUrl/api/pre-orders');

      final response = await client.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: json.encode(request.toJson()),
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        final errorData = json.decode(response.body);
        throw Exception(errorData['message'] ?? 'Failed to submit pre-order');
      }
    } catch (e) {
      throw Exception('Error submitting pre-order: $e');
    }
  }
}
