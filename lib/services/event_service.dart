import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/event.dart';

class EventService {
  // Android emulators: use 10.0.2.2 instead of localhost
  static const _baseUrl = 'http://10.0.2.2:8080/api/events';

  Future<List<Event>> fetchEvents({String? search, String? category}) async {
    final uri = Uri.parse(_baseUrl).replace(queryParameters: {
      if (search != null && search.isNotEmpty) 'search': search,
      'category':? category,
    });
    final response = await http.get(uri);
    if (response.statusCode != 200) throw Exception('Failed to load events');
    final List<dynamic> data = jsonDecode(response.body);
    return data.map((json) => Event.fromJson(json)).toList();
  }
}
