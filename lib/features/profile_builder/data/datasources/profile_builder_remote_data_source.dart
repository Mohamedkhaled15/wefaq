import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/identity_verification.dart';
import '../../domain/entities/identity_verification_request.dart';
import '../../domain/entities/profile_draft.dart';
import '../../domain/entities/profile_status_info.dart';
import '../models/identity_verification_model.dart';
import '../models/profile_status_model.dart';
import '../models/profile_submit_payload.dart';

/// Network access for the frozen Phase 2 contract.
///
/// Both endpoints are protected and rely on the bearer token injected by the
/// app auth interceptor.
abstract interface class ProfileBuilderRemoteDataSource {
  Future<ProfileStatusInfo> fetchStatus();

  /// Sends the six mandatory profile fields plus any picked images.
  ///
  /// JSON is used when there are no files; otherwise the request is multipart
  /// with the `data` object encoded as a JSON string and the images attached.
  Future<void> submitProfile(ProfileDraft draft);

  Future<IdentityVerificationInfo> fetchIdentityStatus();

  Future<void> submitIdentity(IdentityVerificationRequest request);
}

class ProfileBuilderRemoteDataSourceImpl
    implements ProfileBuilderRemoteDataSource {
  ProfileBuilderRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  @override
  Future<ProfileStatusInfo> fetchStatus() async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.memberProfileStatus,
    );

    final json = _body(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);
    return ProfileStatusModel.fromJson(_unwrapProfile(json)).toEntity();
  }

  @override
  Future<void> submitProfile(ProfileDraft draft) async {
    final data = ProfileSubmitPayload.fromDraft(draft);
    final photoPaths =
        draft.photoPaths
            .map((path) => path.trim())
            .where((path) => path.isNotEmpty)
            .toList();
    final identityFront = draft.identityFrontPath.trim();
    final identitySelfie = draft.identitySelfiePath.trim();
    final hasFiles =
        photoPaths.isNotEmpty ||
        identityFront.isNotEmpty ||
        identitySelfie.isNotEmpty;

    final Response<Map<String, dynamic>> response;

    if (!hasFiles) {
      response = await _client.post<Map<String, dynamic>>(
        ApiEndpoints.memberProfileSubmit,
        data: {'data': data},
      );
    } else {
      final formData = FormData();

      // The contract expects `data` as a JSON string inside multipart bodies.
      formData.fields.add(MapEntry('data', jsonEncode(data)));

      if (photoPaths.isNotEmpty) {
        // First image is the main photo, the rest fill the gallery array.
        formData.files.add(
          MapEntry('photo', await _multipartFile(photoPaths.first)),
        );
        for (final path in photoPaths.skip(1)) {
          formData.files.add(MapEntry('photos[]', await _multipartFile(path)));
        }
      }

      if (identityFront.isNotEmpty) {
        formData.files.add(
          MapEntry('identity_front', await _multipartFile(identityFront)),
        );
      }
      if (identitySelfie.isNotEmpty) {
        formData.files.add(
          MapEntry('identity_selfie', await _multipartFile(identitySelfie)),
        );
      }

      response = await _client.post<Map<String, dynamic>>(
        ApiEndpoints.memberProfileSubmit,
        data: formData,
        options: Options(contentType: 'multipart/form-data'),
      );
    }

    final json = _body(response.data, response.statusCode, allowEmpty: true);
    _ensureSuccess(json, response.statusCode);
  }

  @override
  Future<IdentityVerificationInfo> fetchIdentityStatus() async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.identityVerificationStatus,
    );

    final json = _body(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);
    return IdentityVerificationModel.fromJson(_unwrapIdentity(json)).toEntity();
  }

  @override
  Future<void> submitIdentity(IdentityVerificationRequest request) async {
    final hasFiles = request.hasFrontImage || request.hasSelfieImage;

    final Response<Map<String, dynamic>> response;

    if (!hasFiles) {
      response = await _client.post<Map<String, dynamic>>(
        ApiEndpoints.identityVerificationSubmit,
        data: request.toJson(),
      );
    } else {
      final formData = FormData.fromMap(request.toJson());

      if (request.hasFrontImage) {
        formData.files.add(
          MapEntry(
            'identity_front',
            await _multipartFile(request.identityFrontPath),
          ),
        );
      }
      if (request.hasSelfieImage) {
        formData.files.add(
          MapEntry(
            'identity_selfie',
            await _multipartFile(request.identitySelfiePath),
          ),
        );
      }

      response = await _client.post<Map<String, dynamic>>(
        ApiEndpoints.identityVerificationSubmit,
        data: formData,
        options: Options(contentType: 'multipart/form-data'),
      );
    }

    final json = _body(response.data, response.statusCode, allowEmpty: true);
    _ensureSuccess(json, response.statusCode);
  }

  /// Removes the `data` envelope and one common nested resource level.
  Map<String, dynamic> _unwrapProfile(Map<String, dynamic> json) {
    final envelope = json.getMap(['data', 'payload', 'result']);
    final body = envelope ?? json;
    if (body.isEmpty) return json;

    return body.getMap([
          'profile',
          'profile_status',
          'profileStatus',
          'status_info',
        ]) ??
        body;
  }

  Map<String, dynamic> _unwrapIdentity(Map<String, dynamic> json) {
    final envelope = json.getMap(['data', 'payload', 'result']);
    final body = envelope ?? json;
    if (body.isEmpty) return json;

    return body.getMap([
          'identity_verification',
          'identityVerification',
          'identity',
          'verification',
          'document',
        ]) ??
        body;
  }

  Map<String, dynamic> _body(
    Map<String, dynamic>? data,
    int? statusCode, {
    bool allowEmpty = false,
  }) {
    if (data == null || data.isEmpty) {
      final isSuccess =
          statusCode != null && statusCode >= 200 && statusCode < 300;
      if (allowEmpty && isSuccess) return const <String, dynamic>{};
      throw ApiBusinessException(statusCode: statusCode);
    }
    return Map<String, dynamic>.from(data);
  }

  /// Business failures may arrive as HTTP 200 with `result: false`.
  void _ensureSuccess(Map<String, dynamic> json, int? statusCode) {
    if (json.isEmpty) return;

    final hasResultFlag =
        json.containsKey('result') || json.containsKey('success');
    final success = !hasResultFlag || json.getBool(['result', 'success']);
    if (success) return;

    throw ApiBusinessException(
      message: _nullableMessage(json),
      statusCode: statusCode,
      errors: json.getMap(['errors']),
      isRegistered: json.getBool(['is_registered', 'isRegistered']),
    );
  }

  String? _nullableMessage(Map<String, dynamic> json) {
    final message = json.getNullableString(['message', 'msg', 'error']);
    if (message != null) return message;

    final data = json.getMap(['data']);
    return data?.getNullableString(['message', 'msg', 'error']);
  }

  Future<MultipartFile> _multipartFile(String path) async {
    final filename = path.split(RegExp(r'[/\\]')).last;
    return MultipartFile.fromFile(path, filename: filename);
  }
}
