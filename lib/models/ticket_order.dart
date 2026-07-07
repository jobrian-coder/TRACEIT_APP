import 'event.dart';

class TicketOrder {
  final String id;
  final Event event;
  final int quantity;
  final double totalPrice;
  final DateTime purchaseDate;

  const TicketOrder({
    required this.id,
    required this.event,
    required this.quantity,
    required this.totalPrice,
    required this.purchaseDate,
  });

  factory TicketOrder.fromJson(Map<String, dynamic> json) {
    return TicketOrder(
      id: json['id'].toString(),
      event: Event.fromJson(json['event'] as Map<String, dynamic>),
      quantity: json['quantity'] as int,
      totalPrice: (json['totalPrice'] as num).toDouble(),
      purchaseDate: DateTime.parse(json['purchaseDate'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'event': {
        'id': event.id,
        'title': event.title,
        'dateTime': event.dateTime.toIso8601String().substring(0, 19),
        'location': event.location,
        'imageUrl': event.imageUrl,
        'price': event.price,
        'category': event.category,
        'description': event.description,
      },
      'quantity': quantity,
      'totalPrice': totalPrice,
      'purchaseDate': purchaseDate.toIso8601String().substring(0, 19),
    };
  }
}
