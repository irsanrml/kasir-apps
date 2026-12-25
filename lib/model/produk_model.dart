import 'package:tugas5/model/cart_item_model.dart';

class ProdukModel {
  new({
    this.id = 0,
    this.productId = 'SKU-000',
    this.image = '',
    required this.name,
    required this.price,
    required this.unit,
  });

  final int id;
  final String productId;
  final String image;
  final String name;
  final double price;
  final String unit;

  CartItemModel toCart() {
    return CartItemModel(
      id: id,
      productId: productId,
      name: name,
      image: image,
      price: price,
      quantity: 1,
      unit: unit,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != 0) 'id':id,
      'product_id':id !=0 ? 'SKU-00$id' : productId,
      'image': image,
      'name': name,
      'price': price,
      'unit': unit,
    };
  }

  static ProdukModel fromMap(Map<String, dynamic> json) {
    return ProdukModel(
      id: json['id'],
      productId: json['product_id'],
      image: json['image'],
      name: json['name'],
      price: json['price'],
      unit: json['unit'],
    );
  }
}
