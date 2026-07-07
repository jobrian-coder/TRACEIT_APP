import 'dart:convert';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/ticket_order.dart';

class OrdersProvider extends ChangeNotifier {
  final List<TicketOrder> _orders = [];
  
  // Use 10.0.2.2 for Android emulators, localhost for other platforms
  static String get _ordersUrl {
    if (kIsWeb) {
      return 'http://localhost:8080/api/orders';
    } else if (Platform.isAndroid) {
      return 'http://10.0.2.2:8080/api/orders';
    } else {
      return 'http://localhost:8080/api/orders';
    }
  }

  List<TicketOrder> get orders => List.unmodifiable(_orders);

  Future<void> fetchOrders() async {
    try {
      final response = await http.get(Uri.parse(_ordersUrl)).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        _orders.clear();
        _orders.addAll(data.map((json) => TicketOrder.fromJson(json)).toList());
        // Sort newest first
        _orders.sort((a, b) => b.purchaseDate.compareTo(a.purchaseDate));
        notifyListeners();
      } else {
        debugPrint('Failed to fetch orders from backend: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Error fetching orders: $e');
    }
  }

  Future<void> addOrder(TicketOrder order) async {
    // Add locally immediately so mock confirmation works offline
    _orders.insert(0, order);
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse(_ordersUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(order.toJson()),
      ).timeout(const Duration(seconds: 5));

      if (response.statusCode != 200 && response.statusCode != 201) {
        debugPrint('Backend rejected order: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Failed to POST order to backend: $e');
    }
  }
}
