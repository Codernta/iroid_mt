import 'package:equatable/equatable.dart';

abstract class ScreenDataEntity extends Equatable {
  final List<String> categories;
  final List<DesignEntity> mostPopular;
  final List<DesignEntity> topSaved;

  const ScreenDataEntity({
    required this.categories,
    required this.mostPopular,
    required this.topSaved,
  });

  @override
  List<Object?> get props => [categories, mostPopular, topSaved];

  // *** FIX 1: The contract must be defined here ***
  Map<String, dynamic> toJson();
}

abstract class DesignEntity extends Equatable {
  final String id;
  final String name;
  final String imageUrl;
  final String price;
  final String oldPrice;
  final double rating;
  final int reviews;

  const DesignEntity({
    required this.id,
    required this.name,
    required String imageUrl,
    required this.price,
    required this.oldPrice,
    required this.rating,
    required this.reviews,
  }) : imageUrl = imageUrl;

  @override
  List<Object?> get props =>
      [id, name, imageUrl, price, oldPrice, rating, reviews];

  // *** FIX 2: The contract must be defined here ***
  Map<String, dynamic> toJson();
}