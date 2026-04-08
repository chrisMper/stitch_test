class Dish {
  final String id;
  final String name;
  final double price;
  final String description;
  final String imagePath;
  final List<String> ingredients;

  const Dish({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.imagePath,
    required this.ingredients,
  });

  String get formattedPrice => 'LKR ${price.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => "${m[1]},")}';
}

class CartItem {
  final Dish dish;
  int quantity;

  CartItem({
    required this.dish,
    this.quantity = 1,
  });

  double get total => dish.price * quantity;
}
