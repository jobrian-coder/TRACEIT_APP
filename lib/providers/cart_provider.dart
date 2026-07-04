import 'package:flutter/foundation.dart';
import '../models/event.dart';

class CartProvider extends ChangeNotifier {
  Event? _event;
  int _quantity = 1;

  Event? get event => _event;
  int get quantity => _quantity;

  double get totalPrice => (_event?.price ?? 0) * _quantity;

  void startOrder(Event event) {
    _event = event;
    _quantity = 1;
    notifyListeners();
  }

  void setQuantity(int quantity) {
    if (quantity >= 1 && quantity <= 10) {
      _quantity = quantity;
      notifyListeners();
    }
  }

  void clear() {
    _event = null;
    _quantity = 1;
    notifyListeners();
  }
}
