import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/design_model.dart';
import '../../core/error/exceptions.dart';


abstract class DesignRemoteDataSource {
  Future<ScreenDataModel> getDesignDetails();
}

class DesignRemoteDataSourceImpl implements DesignRemoteDataSource {
  final http.Client client;

  DesignRemoteDataSourceImpl({required this.client});

  @override
  Future<ScreenDataModel> getDesignDetails() async {

    const url = 'YOUR_API_ENDPOINT_HERE';

    await Future.delayed(const Duration(seconds: 1));

    try {
      final dummyJson = json.encode({
        'categories': ['Saree', 'Lehenga', 'Gown', 'Kurti'],
        'mostPopular': [
          DesignModel.dummy().toJson(),
          DesignModel.dummy().toJson()
        ],
        'topSaved': [
          DesignModel.dummy().toJson(),
          DesignModel.dummy().toJson()
        ],
      });

      return ScreenDataModel.fromJson(json.decode(dummyJson));
    } catch (e) {
      throw ServerException();
    }
  }
}