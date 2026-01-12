import 'package:equatable/equatable.dart';

class FashionEntity extends Equatable {
  final ProfileEntity profile;
  final List<CategoryEntity> categories;
  final List<ProductEntity> mostPopular;
  final List<BannerEntity> allTimeFav;
  final BannerEntity lehenga;
  final List<ProductEntity> topSaled;
  final BannerEntity breezyCotton;
  final BannerEntity friendlyFloral;

  const FashionEntity({
    required this.profile,
    required this.categories,
    required this.mostPopular,
    required this.allTimeFav,
    required this.lehenga,
    required this.topSaled,
    required this.breezyCotton,
    required this.friendlyFloral,
  });

  @override
  List<Object?> get props => [profile, categories, mostPopular, allTimeFav, lehenga, topSaled, breezyCotton, friendlyFloral];
}

// Sub-entities
class ProfileEntity extends Equatable {
  final String name, designation, image;
  const ProfileEntity({required this.name, required this.designation, required this.image});
  @override List<Object?> get props => [name, designation, image];
}

class CategoryEntity extends Equatable {
  final int id;
  final String name, image;
  const CategoryEntity({required this.id, required this.name, required this.image});
  @override List<Object?> get props => [id, name, image];
}

class ProductEntity extends Equatable {
  final int id;
  final String name, description, image, currency, reviewsCount;
  final double price, originalPrice, rating;
  const ProductEntity({
    required this.id, required this.name, required this.description,
    required this.image, required this.currency, required this.reviewsCount,
    required this.price, required this.originalPrice, required this.rating,
  });
  @override List<Object?> get props => [id, name, price];
}

class BannerEntity extends Equatable {
  final String title, subtitle, image, brand;
  const BannerEntity({required this.title, required this.subtitle, required this.image, this.brand = ""});
  @override List<Object?> get props => [title, subtitle, image, brand];
}