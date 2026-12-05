import 'package:material_ui/material_ui.dart';
import 'package:tugas5/model/produk_model.dart';

class CartProvider with ChangeNotifier {
  final List<ProdukModel> _items = [];

  List<ProdukModel> get items => _items;

  void addToCart(ProdukModel item) {
    final existingProduct = product(item.id);

    if (existingProduct != null) {
      item.quantity = item.quantity + 1;
    } else {
      item.quantity = 1;
      _items.add(item);
    }
    notifyListeners();
  }

  void removeFromCart(ProdukModel item) {
    final existingProduct = product(item.id);
    if (existingProduct != null && item.quantity > 1) {
      item.quantity = item.quantity - 1;
    } else {
      _items.remove(item);
    }
    notifyListeners();
  }

  ProdukModel? product(String id) {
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

  double get totalPrice {
    double total = 0;

    for (var item in _items) {
      total = total + (item.price * item.quantity);
    }
    return total;
  }
}
