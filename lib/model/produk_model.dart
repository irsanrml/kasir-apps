import 'package:tugas5/model/cart_item_model.dart';

class ProdukModel {
  new({
    required this.id,
    required this.image,
    required this.name,
    required this.price,
    required this.unit,
  });

  final String id;
  final String image;
  final String name;
  final double price;
  final String unit;

  CartItemModel toCart() {
    return CartItemModel(
      id: id,
      name: name,
      image: image,
      price: price,
      quantity: 1,
      unit: unit,
    );
  }
}
