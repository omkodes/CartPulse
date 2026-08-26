class ChatMessage {
  final String text;
  final bool isUser;
  final bool isGuardrail;

  ChatMessage({
    required this.text,
    required this.isUser,
    this.isGuardrail = false,
  });
}

class CartItem {
  final String productName;
  final String color;
  final String size;
  final int quantity;
  final int pricePaise;

  CartItem({
    required this.productName,
    required this.color,
    required this.size,
    required this.quantity,
    required this.pricePaise,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      productName: json['name'],
      color: json['color'],
      size: json['size'],
      quantity: json['quantity'],
      pricePaise: json['price_paise'],
    );
  }
}

class OrderSummary {
  final List<CartItem> cartItems;
  final int totalAmount;

  OrderSummary({required this.cartItems, required this.totalAmount});

  factory OrderSummary.fromJson(Map<String, dynamic> json) {
    var list = json['cart_items'] as List;
    List<CartItem> cartList = list.map((i) => CartItem.fromJson(i)).toList();

    return OrderSummary(cartItems: cartList, totalAmount: json['total_amount']);
  }
}
