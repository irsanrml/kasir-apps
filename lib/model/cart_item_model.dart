class CartItemModel {
  new({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.quantity,
    required this.unit,
  });
  final String id;
  final String name;
  final String image;
  final double price;
  final String unit;

  double quantity;

  double get total => price * quantity;
}
