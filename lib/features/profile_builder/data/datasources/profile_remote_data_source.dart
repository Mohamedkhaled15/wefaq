import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/utils/safe_json_ext.dart';
import '../models/profile_draft_model.dart';
import '../models/profile_review_status_model.dart';

abstract interface class ProfileRemoteDataSource {
  /// `POST member/profile/submit` — multipart upload of the profile draft.
  Future<ProfileReviewStatusModel> submitProfile({
    required ProfileDraftModel draft,
    String? authorizationHeader,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
  });

  /// `GET member/profile/status` — review status from the server.
  Future<ProfileReviewStatusModel> fetchProfileStatus({
    CancelToken? cancelToken,
  });

  /// `GET member/profile` — editable profile snapshot from the server.
  /// Returns `null` when the backend responds with 404 or an empty payload.
  Future<ProfileDraftModel?> fetchProfile({CancelToken? cancelToken});
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  ProfileRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  @override
  Future<ProfileReviewStatusModel> submitProfile({
    required ProfileDraftModel draft,
    String? authorizationHeader,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
  }) async {
    final formData = FormData();
    formData.fields.add(MapEntry('data', jsonEncode(draft.toSubmitData())));

    // Photo order is the display order; the first photo is the main one.
    for (final path in draft.photoPaths) {
      await _addFile(formData, 'photos[]', path);
    }
    await _addFile(formData, 'identity_front', draft.identityFrontPath);
    if (draft.identitySelfiePath.trim().isNotEmpty) {
      await _addFile(formData, 'identity_selfie', draft.identitySelfiePath);
    }

    final response = await _client.post<Map<String, dynamic>>(
      ApiEndpoints.profileSubmit,
      data: formData,
      options: Options(
        contentType: Headers.multipartFormDataContentType,
        headers:
            authorizationHeader == null
                ? null
                : {'Authorization': authorizationHeader},
      ),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);
    return ProfileReviewStatusModel.fromJson(_data(json));
  }

  @override
  Future<ProfileReviewStatusModel> fetchProfileStatus({
    CancelToken? cancelToken,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.profileStatus,
      cancelToken: cancelToken,
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);
    return ProfileReviewStatusModel.fromJson(_data(json));
  }

  @override
  Future<ProfileDraftModel?> fetchProfile({CancelToken? cancelToken}) async {
    try {
      final response = await _client.get<Map<String, dynamic>>(
        ApiEndpoints.profile,
        cancelToken: cancelToken,
      );
      if (response.data == null) return null;
      final json = Map<String, dynamic>.from(response.data!);
      _ensureSuccess(json, response.statusCode);
      final data = _data(json);
      final nested = data.getMap(['data']);
      final map = nested ?? data;
      if (map.isEmpty) return null;
      return ProfileDraftModel.fromJson(map);
    } on DioException catch (error) {
      if (error.response?.statusCode == 404) return null;
      rethrow;
    }
  }

  /// Adds a local file to the multipart payload.
  ///
  /// Paths that were cleared or no longer exist on disk are skipped; the
  /// backend validates the required parts and returns field-level errors.
  Future<void> _addFile(FormData formData, String field, String path) async {
    final trimmed = path.trim();
    if (trimmed.isEmpty) return;

    final file = File(trimmed);
    if (!await file.exists()) return;

    formData.files.add(
      MapEntry(
        field,
        await MultipartFile.fromFile(file.path, filename: _fileName(file)),
      ),
    );
  }

  String _fileName(File file) {
    final segments = file.uri.pathSegments;
    return segments.isEmpty ? 'upload' : segments.last;
  }

  Map<String, dynamic> _payload(Map<String, dynamic>? data, int? statusCode) {
    if (data == null) {
      throw ApiBusinessException(statusCode: statusCode);
    }
    return Map<String, dynamic>.from(data);
  }

  /// Aiz-style endpoints report business failures with HTTP 200 + `result`.
  void _ensureSuccess(Map<String, dynamic> json, int? statusCode) {
    final hasResultFlag =
        json.containsKey('result') || json.containsKey('success');
    if (hasResultFlag && !json.getBool(['result', 'success'])) {
      throw ApiBusinessException(
        message: json.getNullableString(['message', 'error']),
        statusCode: statusCode,
        errors: json.getMap(['errors']),
      );
    }
  }

  /// Unwraps the `data` envelope; falls back to the root object.
  Map<String, dynamic> _data(Map<String, dynamic> json) {
    return json.getMap(['data', 'payload']) ?? json;
  }
}
