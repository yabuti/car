import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../data/model/delivery/delivery_request_model.dart';

class DeliveryRepository {
  final String baseUrl;
  final String? authToken;

  DeliveryRepository({
    required this.baseUrl,
    this.authToken,
  });

  Future<Map<String, dynamic>> submitDeliveryRequest(
    DeliveryRequestModel request,
  ) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      };

      if (authToken != null) {
        headers['Authorization'] = 'Bearer $authToken';
      }

      final response = await http.post(
        Uri.parse('$baseUrl/delivery/request'),
        headers: headers,
        body: json.encode(request.toJson()),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return json.decode(response.body);
      } else {
        final errorBody = json.decode(response.body);
        throw Exception(errorBody['message'] ?? 'Failed to submit delivery request');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<Map<String, dynamic>> getMyDeliveryRequests() async {
    try {
      final headers = {
        'Accept': 'application/json',
      };

      if (authToken != null) {
        headers['Authorization'] = 'Bearer $authToken';
      }

      final response = await http.get(
        Uri.parse('$baseUrl/delivery/requests'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load delivery requests');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
