import 'dart:convert';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;
import '../models/event.dart';

class EventService {
  // Use 10.0.2.2 for Android emulators, localhost for other platforms
  static String get _baseUrl {
    if (kIsWeb) {
      return 'http://localhost:8080/api/events';
    } else if (Platform.isAndroid) {
      return 'http://10.0.2.2:8080/api/events';
    } else {
      return 'http://localhost:8080/api/events';
    }
  }


  Future<List<Event>> fetchEvents({String? search, String? category}) async {
    final uri = Uri.parse(_baseUrl).replace(queryParameters: {
      if (search != null && search.isNotEmpty) 'search': search,
      if (category != null && category.isNotEmpty) 'category': category,
    });
    final response = await http.get(uri);
    if (response.statusCode != 200) throw Exception('Failed to load events');
    final List<dynamic> data = jsonDecode(response.body);
    return data.map((json) => Event.fromJson(json)).toList();
  }

  Future<Event> createEvent(Event event, String role) async {
    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {
        'Content-Type': 'application/json',
        'X-User-Role': role,
      },
      body: jsonEncode(event.toJson()),
    );

    if (response.statusCode == 201) {
      return Event.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 403) {
      throw Exception('Access denied: Admin role required.');
    } else {
      throw Exception('Failed to create event: ${response.body}');
    }
  }
}
