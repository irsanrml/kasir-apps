import 'package:material_ui/material_ui.dart';
import 'package:tugas5/model/cart_item_model.dart';

class CartProvider with ChangeNotifier {
  final List<CartItemModel> _items = [];
  final int _tax = 11;

  int get tax => _tax;

  List<CartItemModel> get items => _items;

  void addToCart(CartItemModel item) {
    final index = _items.indexWhere((existing) => existing.id == item.id);
    if (index >= 0) {
      _items[index].quantity += item.quantity > 0 ? item.quantity : 1;
    } else {
      _items.add(item);
    }
    notifyListeners();
    return;
  }

  void incrementProduct(String id) {
    final index = _items.indexWhere((item) => item.id == id);
    if (index >= 0) {
      _items[index].quantity++;
    }
    notifyListeners();
  }

  void removeFromCart(String id) {
    final existingProduct = product(id);
    if (existingProduct != null && existingProduct.quantity > 1) {
      existingProduct.quantity--;
    } else {
      _items.remove(existingProduct);
    }
    notifyListeners();
  }

  CartItemModel? product(String id) {
    return _items.where((item) => item.id == id).firstOrNull;
  }

  double productQty(String id) {
    final existingProduct = product(id);

    if (existingProduct != null) {
      return existingProduct.quantity;
    } else {
      return 0;
    }
  }

  double get totalAmount {
    double total = 0.0;

    for (var item in _items) {
      total += item.price * item.quantity;
    }
    return total;
  }

  double get subtotalPrice {
    double total = 0;

    for (var item in _items) {
      total = total + item.total;
    }
    return total;
  }

  double get pajak {
    return subtotalPrice * (_tax / 100);
  }

  double get totalPrice {
    final discount = 0;
    return subtotalPrice + pajak - discount;
  }

  double get totalQty {
    double total = 0;

    for (var item in _items) {
      total = total + item.quantity;
    }
    return total;
  }
}
