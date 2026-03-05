import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:teccod/models/order.dart';

import '../exceptions/api_ exceptions.dart';

Future<Order> createOrder({
  required int userId,
  required int serviceId,
}) async {
  const url = 'https://-api-domain.com/api/orders'; //api?
  final body = jsonEncode({'userId': userId, 'serviceId': serviceId});

  try {
    final response = await http
        .post(
          Uri.parse(url),
          headers: {'Content-Type': 'application/json'},
          body: body,
        )
        .timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      // Успех: парсим JSON и возвращаем Order
      final Map<String, dynamic> json = jsonDecode(response.body);
      return Order.fromJson(json);
    } else {
      // Ошибка сервера (статус 400+)
      String errorMessage;
      try {
        final errorJson = jsonDecode(response.body);
        errorMessage = errorJson['message'] ?? 'Unknown server error';
      } catch (_) {
        errorMessage = 'Server error (${response.statusCode})';
      }
      throw ApiException(errorMessage, statusCode: response.statusCode);
    }
  } on SocketException {
    // Нет интернета
    throw ApiException('No internet connection. Please check your network.');
  } on TimeoutException {
    // Превышен таймаут
    throw ApiException('Request timeout. Please try again.');
  } catch (e) {

    throw ApiException('Unexpected error: $e');
  }
}