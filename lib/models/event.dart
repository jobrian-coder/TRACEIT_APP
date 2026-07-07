class Event {
  final String id;
  final String title;
  final DateTime dateTime;
  final String location;
  final String imageUrl;
  final double price;
  final String category;
  final String description;

  const Event({
    required this.id,
    required this.title,
    required this.dateTime,
    required this.location,
    required this.imageUrl,
    required this.price,
    required this.category,
    required this.description,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'].toString(),
      title: json['title'] as String,
      dateTime: DateTime.parse(json['dateTime'] as String),
      location: json['location'] as String,
      imageUrl: json['imageUrl'] as String,
      price: (json['price'] as num).toDouble(),
      category: json['category'] as String? ?? 'General',
      description: json['description'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'dateTime': dateTime.toIso8601String().substring(0, 19),
      'location': location,
      'imageUrl': imageUrl,
      'price': price,
      'category': category,
      'description': description,
    };
  }
}
