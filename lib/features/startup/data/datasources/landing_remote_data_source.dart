import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/utils/safe_json_ext.dart';
import '../models/landing_slide_model.dart';

abstract interface class LandingRemoteDataSource {
  Future<List<LandingSlideModel>> fetchSlides({CancelToken? cancelToken});
}

class LandingRemoteDataSourceImpl implements LandingRemoteDataSource {
  LandingRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  @override
  Future<List<LandingSlideModel>> fetchSlides({
    CancelToken? cancelToken,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.landingSlider,
      cancelToken: cancelToken,
    );

    final data = response.data;
    if (data == null) {
      throw ApiBusinessException(statusCode: response.statusCode);
    }

    final json = Map<String, dynamic>.from(data);
    if (json.containsKey('result') &&
        !json.getBool(['result'], defaultValue: true)) {
      throw ApiBusinessException(
        message: json.getNullableString(['message', 'error', 'msg']),
        statusCode: response.statusCode,
      );
    }

    return json
        .getListAs([
          'data',
          'items',
          'results',
          'list',
        ], LandingSlideModel.fromJson)
        .where((slide) => slide.hasImage)
        .toList();
  }
}
