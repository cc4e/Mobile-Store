import 'package:equatable/equatable.dart';

class CartItemModel extends Equatable {
  final int productId;
  final String productName;
  final String imageName;
  final double price;
  final int quantity;

  const CartItemModel({
    required this.productId,
    required this.productName,
    required this.imageName,
    required this.price,
    required this.quantity,
  });

  double get totalPrice => price * quantity;

  CartItemModel copyWith({
    int? productId,
    String? productName,
    String? imageName,
    double? price,
    int? quantity,
  }) {
    return CartItemModel(
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      imageName: imageName ?? this.imageName,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
    );
  }

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      productId: (json['product_id'] as num).toInt(),
      productName: json['product_name'] as String,
      imageName: json['image_name'] as String,
      price: (json['price'] as num).toDouble(),
      quantity: (json['quantity'] as num).toInt(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product_id': productId,
      'product_name': productName,
      'image_name': imageName,
      'price': price,
      'quantity': quantity,
    };
  }

  @override
  List<Object> get props => [
    productId,
    productName,
    imageName,
    price,
    quantity,
  ];
}
