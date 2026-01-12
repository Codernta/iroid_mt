import '../../domain/entities/design_entity.dart';

// Dummy Model for the entire screen data
class ScreenDataModel extends ScreenDataEntity {
  const ScreenDataModel({
    required List<String> categories,
    required List<DesignModel> mostPopular,
    required List<DesignModel> topSaved,
  }) : super(
    categories: categories,
    mostPopular: mostPopular,
    topSaved: topSaved,
  );

  factory ScreenDataModel.fromJson(Map<String, dynamic> json) {
    // Implement your API parsing logic here
    return ScreenDataModel(
      categories: (json['categories'] as List).cast<String>(),
      mostPopular: (json['mostPopular'] as List)
          .map((i) => DesignModel.fromJson(i))
          .toList(),
      topSaved: (json['topSaved'] as List)
          .map((i) => DesignModel.fromJson(i))
          .toList(),
    );
  }

  // *** NEW: Implement toJson() for serialization/dummy response ***
  Map<String, dynamic> toJson() {
    return {
      'categories': categories,
      'mostPopular': mostPopular.map((e) => e.toJson()).toList(),
      'topSaved': topSaved.map((e) => e.toJson()).toList(),
    };
  }
}

// Dummy Model for a single design item
class DesignModel extends DesignEntity {
  const DesignModel({
    required String id,
    required String name,
    required String imageUrl,
    required String price,
    required String oldPrice,
    required double rating,
    required int reviews,
  }) : super(
    id: id,
    name: name,
    imageUrl: imageUrl,
    price: price,
    oldPrice: oldPrice,
    rating: rating,
    reviews: reviews,
  );

  factory DesignModel.fromJson(Map<String, dynamic> json) {
    // Basic implementation for parsing
    return DesignModel(
      id: json['id'],
      name: json['name'],
      imageUrl: json['imageUrl'],
      price: json['price'],
      oldPrice: json['oldPrice'],
      rating: json['rating'].toDouble(),
      reviews: json['reviews'],
    );
  }

  // *** NEW: Implement toJson() for serialization/dummy response ***
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'price': price,
      'oldPrice': oldPrice,
      'rating': rating,
      'reviews': reviews,
    };
  }

  factory DesignModel.dummy() => const DesignModel(
    id: '1',
    name: 'Gown',
    imageUrl: 'assets/images/placeholder_gown.jpg',
    price: '₹399',
    oldPrice: '₹1,500',
    rating: 4.5,
    reviews: 181,
  );
}