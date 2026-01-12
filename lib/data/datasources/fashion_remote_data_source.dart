// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import '../../core/error/exceptions.dart';
// import '../models/fashion_model.dart';
//
// abstract class FashionRemoteDataSource {
//   Future<FashionModel> getFashionData();
// }
//
// class FashionRemoteDataSourceImpl implements FashionRemoteDataSource {
//   final http.Client client;
//
//   FashionRemoteDataSourceImpl({required this.client});
//
//   @override
//   Future<FashionModel> getFashionData() async {
//     const String url = 'https://stage-ncomfort.b4production.com/api/fashion';
//
//     try {
//       // Your API is a POST request
//       final response = await client.post(
//         Uri.parse(url),
//         headers: {
//           'Content-Type': 'application/json',
//           'Accept': 'application/json',
//         },
//       );
//
//       if (response.statusCode == 200) {
//         final Map<String, dynamic> decodedJson = json.decode(response.body);
//
//         // Ensure the API status is success
//         if (decodedJson['status'] == 'success') {
//           return FashionModel.fromJson(decodedJson);
//         } else {
//           throw ServerException();
//         }
//       } else {
//         throw ServerException();
//       }
//     } catch (e) {
//       throw ServerException();
//     }
//   }
// }