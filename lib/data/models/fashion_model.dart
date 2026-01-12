// import '../../domain/entities/fashion_entity.dart';
//
// class FashionModel extends FashionEntity {
//   const FashionModel({
//     required ProfileModel profile,
//     required List<CategoryModel> categories,
//     required List<ProductModel> mostPopular,
//     required List<BannerModel> allTimeFav,
//     required BannerModel lehenga,
//     required List<ProductModel> topSaled,
//     required BannerModel breezyCotton,
//     required BannerModel friendlyFloral,
//   }) : super(
//     profile: profile, categories: categories, mostPopular: mostPopular,
//     allTimeFav: allTimeFav, lehenga: lehenga, topSaled: topSaled,
//     breezyCotton: breezyCotton, friendlyFloral: friendlyFloral,
//   );
//
//   factory FashionModel.fromJson(Map<String, dynamic> json) {
//     final data = json['data'];
//     return FashionModel(
//       profile: ProfileModel.fromJson(data['tailor_near_you']['profile']),
//       categories: (data['designs_by_arya']['categories'] as List).map((e) => CategoryModel.fromJson(e)).toList(),
//       mostPopular: (data['most_popular']['products'] as List).map((e) => ProductModel.fromJson(e)).toList(),
//       allTimeFav: (data['all_time_fav']['banners'] as List).map((e) => BannerModel.fromJson(e)).toList(),
//       lehenga: BannerModel.fromJson(data['lehenga']['banner']),
//       topSaled: (data['top_saled']['products'] as List).map((e) => ProductModel.fromJson(e)).toList(),
//       breezyCotton: BannerModel.fromJson(data['breezy_cotton']['banner']),
//       friendlyFloral: BannerModel.fromJson(data['friendly_floral']['banner']),
//     );
//   }
// }
//
// // Add similar .fromJson factory constructors for ProfileModel, ProductModel, etc.
// // Example for Product:
// class ProductModel extends ProductEntity {
//   const ProductModel({required int id, required String name, required String description, required String image, required String currency, required String reviewsCount, required double price, required double originalPrice, required double rating})
//       : super(id: id, name: name, description: description, image: image, currency: currency, reviewsCount: reviewsCount, price: price, originalPrice: originalPrice, rating: rating);
//
//   factory ProductModel.fromJson(Map<String, dynamic> json) {
//     return ProductModel(
//       id: json['id'],
//       name: json['name'],
//       description: json['description'],
//       image: json['image'],
//       currency: json['currency'],
//       reviewsCount: json['reviews_count'],
//       price: json['price'].toDouble(),
//       originalPrice: json['original_price'].toDouble(),
//       rating: json['rating'].toDouble(),
//     );
//   }
// }
//
// // Repeat for CategoryModel, ProfileModel, and BannerModel...