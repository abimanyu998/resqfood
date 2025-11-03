class CartItem {
  final String name;
  final int price;
  final int quantity;
  final String image;

  CartItem({
    required this.name,
    required this.price,
    required this.quantity,
    required this.image,
  });

  CartItem copyWith({
    String? name,
    int? price,
    int? quantity,
    String? image,
  }) {
    return CartItem(
      name: name ?? this.name,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      image: image ?? this.image,
    );
  }
}