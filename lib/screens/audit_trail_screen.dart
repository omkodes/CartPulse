import 'package:flutter/material.dart';
import 'dart:convert';
import '../services/api_service.dart';

class AuditTrailScreen extends StatefulWidget {
  final String sessionId;
  const AuditTrailScreen({super.key, required this.sessionId});

  @override
  State<AuditTrailScreen> createState() => _AuditTrailScreenState();
}

class _AuditTrailScreenState extends State<AuditTrailScreen> {
  late Future<List<dynamic>> _auditLogsFuture;

  @override
  void initState() {
    super.initState();
    _auditLogsFuture = ApiService.getAuditLogs(widget.sessionId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // Slate 900
      appBar: AppBar(
        title: const Text(
          'Agent Reasoning Timeline',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _auditLogsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error loading logs: ${snapshot.error}',
                style: const TextStyle(color: Colors.white),
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                'No events found.',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          final logs = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            itemCount: logs.length,
            itemBuilder: (context, index) {
              final log = logs[index];
              final date = DateTime.parse(log['created_at']).toLocal();

              final hour = date.hour == 0
                  ? 12
                  : (date.hour > 12 ? date.hour - 12 : date.hour);
              final amPm = date.hour >= 12 ? 'PM' : 'AM';
              final minute = date.minute.toString().padLeft(2, '0');
              final second = date.second.toString().padLeft(2, '0');
              final timeString = '$hour:$minute:$second $amPm';

              final eventType = log['event_type'];
              final detail = log['detail'];

              IconData icon = Icons.info_outline;
              Color iconColor = Colors.blueAccent;
              String title = eventType;
              String description = "";

              if (eventType == 'SESSION_CREATED') {
                icon = Icons.rocket_launch;
                iconColor = Colors.purpleAccent;
                title = "Session Started";
                description = "Agent initialized chat session.";
              } else if (eventType == 'INTENT_PARSED') {
                icon = Icons.psychology;
                iconColor = Colors.orangeAccent;
                title = "Parsed User Intent";
                final intent = detail['intent'];
                if (intent != null) {
                  description =
                      "Detected ${intent['cart_items']?.length ?? 0} items. Checkout Requested: ${intent['checkout_requested']}";
                }
              } else if (eventType == 'GUARDRAIL_TRIGGERED') {
                icon = Icons.gpp_bad;
                iconColor = Colors.redAccent;
                title = "Guardrail Enforced";
                description =
                    "Purchase limit exceeded! Blocked transaction of ₹${(detail['amount'] ?? 0) / 100}.";
              } else if (eventType == 'ORDER_CONFIRMED') {
                icon = Icons.shopping_cart_checkout;
                iconColor = Colors.greenAccent;
                title = "Order Created";
                description =
                    "Successfully created Razorpay Order: ${detail['rzp_order']}";
              } else if (eventType == 'PAYMENT_VERIFIED') {
                icon = Icons.verified;
                iconColor = Colors.tealAccent;
                title = "Payment Verified";
                description =
                    "Payment ${detail['rzp_payment_id']} captured successfully.";
              } else if (eventType == 'USER_CANCELLED') {
                icon = Icons.cancel;
                iconColor = Colors.grey;
                title = "User Cancelled";
                description = "User aborted the checkout flow.";
              }

              final prettyJson = const JsonEncoder.withIndent(
                '  ',
              ).convert(detail);

              return IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: iconColor.withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                            border: Border.all(color: iconColor, width: 2),
                          ),
                          child: Icon(icon, color: iconColor, size: 20),
                        ),
                        if (index != logs.length - 1)
                          Expanded(
                            child: Container(
                              width: 2,
                              color: const Color(0xFF334155), // Slate 700
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  timeString,
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            if (description.isNotEmpty) ...[
                              const SizedBox(height: 6),
                              Text(
                                description,
                                style: TextStyle(
                                  color: Colors.grey.shade300,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                            const SizedBox(height: 12),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1E293B), // Slate 800
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: const Color(0xFF334155),
                                ),
                              ),
                              child: Text(
                                prettyJson,
                                style: const TextStyle(
                                  fontFamily: 'monospace',
                                  fontSize: 12,
                                  color: Colors.greenAccent,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
