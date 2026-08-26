import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Use the live Render backend
  static const String baseUrl = 'https://cartpulse-backend.onrender.com/api';

  static Future<Map<String, dynamic>> sendMessage(
    String sessionId,
    String message,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/chat/message'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'session_id': sessionId, 'message': message}),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception('Failed to send message: ${response.body}');
  }

  static Future<Map<String, dynamic>> confirmOrder(String sessionId) async {
    final response = await http.post(
      Uri.parse('$baseUrl/orders/confirm'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'session_id': sessionId}),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception('Failed to confirm order: ${response.body}');
  }

  static Future<Map<String, dynamic>> verifyOrder(
    String orderId,
    String paymentId,
    String signature,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/orders/verify'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'razorpay_order_id': orderId,
        'razorpay_payment_id': paymentId,
        'razorpay_signature': signature,
      }),
    );

    // Status 400 is returned when payment fails signature verification, we still want to parse it.
    if (response.statusCode == 200 || response.statusCode == 400) {
      return jsonDecode(response.body);
    }
    throw Exception('Failed to verify order');
  }

  static Future<void> failOrder(String orderId, String reason) async {
    await http.post(
      Uri.parse('$baseUrl/orders/fail'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'razorpay_order_id': orderId, 'reason': reason}),
    );
  }

  static Future<List<dynamic>> getAuditLogs(String sessionId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/audit-logs?session_id=$sessionId'),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body) as List<dynamic>;
    }
    throw Exception('Failed to load audit logs');
  }
}
