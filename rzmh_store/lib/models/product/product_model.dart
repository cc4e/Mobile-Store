import 'package:equatable/equatable.dart';

class ProductModel extends Equatable {
  final int id;
  final String productName;
  final String gender;
  final String masterCategory;
  final String subCategory;
  final String articleType;
  final String baseColour;
  final String season;
  final int year;
  final String usage;
  final double price;
  final String imageName;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ProductModel({
    required this.id,
    required this.productName,
    required this.gender,
    required this.masterCategory,
    required this.subCategory,
    required this.articleType,
    required this.baseColour,
    required this.season,
    required this.year,
    required this.usage,
    required this.price,
    required this.imageName,
    this.createdAt,
    this.updatedAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int,
      productName: json['product_name'] as String,
      gender: json['gender'] as String,
      masterCategory: json['master_category'] as String,
      subCategory: json['sub_category'] as String,
      articleType: json['article_type'] as String,
      baseColour: json['base_colour'] as String,
      season: json['season'] as String,
      year: json['year'] as int,
      usage: json['usage'] as String,
      price: (json['price'] as num).toDouble(),
      imageName: json['image_name'] as String,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'product_name': productName,
      'gender': gender,
      'master_category': masterCategory,
      'sub_category': subCategory,
      'article_type': articleType,
      'base_colour': baseColour,
      'season': season,
      'year': year,
      'usage': usage,
      'price': price,
      'image_name': imageName,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  ProductModel copyWith({
    int? id,
    String? productName,
    String? gender,
    String? masterCategory,
    String? subCategory,
    String? articleType,
    String? baseColour,
    String? season,
    int? year,
    String? usage,
    double? price,
    String? imageName,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProductModel(
      id: id ?? this.id,
      productName: productName ?? this.productName,
      gender: gender ?? this.gender,
      masterCategory: masterCategory ?? this.masterCategory,
      subCategory: subCategory ?? this.subCategory,
      articleType: articleType ?? this.articleType,
      baseColour: baseColour ?? this.baseColour,
      season: season ?? this.season,
      year: year ?? this.year,
      usage: usage ?? this.usage,
      price: price ?? this.price,
      imageName: imageName ?? this.imageName,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    productName,
    gender,
    masterCategory,
    subCategory,
    articleType,
    baseColour,
    season,
    year,
    usage,
    price,
    imageName,
    createdAt,
    updatedAt,
  ];
}
