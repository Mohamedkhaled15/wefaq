import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/paginated_response.dart';
import '../../../../core/utils/safe_json_ext.dart';
import '../models/member_card_model.dart';
import '../models/member_interaction_model.dart';
import '../models/public_profile_model.dart';

abstract interface class DiscoverRemoteDataSource {
  /// `GET member/home-with-login`
  Future<List<MemberCardModel>> fetchHomeFeed({CancelToken? cancelToken});

  /// `GET home/new-members`
  Future<List<MemberCardModel>> fetchNewMembers({CancelToken? cancelToken});

  /// `GET member/my-shortlists?page=`
  Future<PaginatedResponse<MemberCardModel>> fetchShortlists({
    required int page,
    CancelToken? cancelToken,
  });

  /// `GET member/public-profile/{userId}`
  Future<PublicProfileModel> fetchPublicProfile(
    int userId, {
    CancelToken? cancelToken,
  });

  /// `GET member/member-info/{userId}`
  Future<MemberInteractionModel> fetchMemberInteraction(
    int userId, {
    CancelToken? cancelToken,
  });

  /// `POST member/express-interest`
  Future<String?> expressInterest(int userId, {CancelToken? cancelToken});

  /// `POST member/add-to-shortlist`
  Future<String?> addToShortlist(int userId, {CancelToken? cancelToken});

  /// `POST member/remove-from-shortlist`
  Future<String?> removeFromShortlist(int userId, {CancelToken? cancelToken});

  /// `POST member/add-to-ignore-list`
  Future<String?> addToIgnoreList(int userId, {CancelToken? cancelToken});

  /// `POST member/report-member`
  Future<String?> reportMember({
    required int userId,
    required String reason,
    CancelToken? cancelToken,
  });

  /// `POST member/profile-picture-view-request`
  Future<String?> requestProfilePictureView(
    int userId, {
    CancelToken? cancelToken,
  });

  /// `POST member/gallery-image-view-request`
  Future<String?> requestGalleryView(int userId, {CancelToken? cancelToken});

  /// `POST member/view-contact-store`
  Future<String?> requestContactView(int userId, {CancelToken? cancelToken});
}

class DiscoverRemoteDataSourceImpl implements DiscoverRemoteDataSource {
  DiscoverRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  @override
  Future<List<MemberCardModel>> fetchHomeFeed({
    CancelToken? cancelToken,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.homeWithLogin,
      cancelToken: cancelToken,
    );
    return _memberList(response);
  }

  @override
  Future<List<MemberCardModel>> fetchNewMembers({
    CancelToken? cancelToken,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.homeNewMembers,
      cancelToken: cancelToken,
    );
    return _memberList(response);
  }

  @override
  Future<PaginatedResponse<MemberCardModel>> fetchShortlists({
    required int page,
    CancelToken? cancelToken,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.myShortlists,
      queryParameters: {'page': page},
      cancelToken: cancelToken,
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);

    return PaginatedResponse<MemberCardModel>.fromJson(
      json,
      MemberCardModel.fromJson,
    );
  }

  @override
  Future<PublicProfileModel> fetchPublicProfile(
    int userId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.publicProfile(userId),
      cancelToken: cancelToken,
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);
    return PublicProfileModel.fromJson(_data(json), userId: userId);
  }

  @override
  Future<MemberInteractionModel> fetchMemberInteraction(
    int userId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.memberInfo(userId),
      cancelToken: cancelToken,
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);
    return MemberInteractionModel.fromJson(_data(json));
  }

  @override
  Future<String?> expressInterest(int userId, {CancelToken? cancelToken}) {
    return _postMessage(
      ApiEndpoints.expressInterest,
      {'user_id': userId},
      cancelToken: cancelToken,
    );
  }

  @override
  Future<String?> addToShortlist(int userId, {CancelToken? cancelToken}) {
    return _postMessage(
      ApiEndpoints.addToShortlist,
      {'user_id': userId},
      cancelToken: cancelToken,
    );
  }

  @override
  Future<String?> removeFromShortlist(int userId, {CancelToken? cancelToken}) {
    return _postMessage(
      ApiEndpoints.removeFromShortlist,
      {'user_id': userId},
      cancelToken: cancelToken,
    );
  }

  @override
  Future<String?> addToIgnoreList(int userId, {CancelToken? cancelToken}) {
    return _postMessage(
      ApiEndpoints.addToIgnoreList,
      {'user_id': userId},
      cancelToken: cancelToken,
    );
  }

  @override
  Future<String?> reportMember({
    required int userId,
    required String reason,
    CancelToken? cancelToken,
  }) {
    return _postMessage(
      ApiEndpoints.reportMember,
      {'user_id': userId, 'reason': reason},
      cancelToken: cancelToken,
    );
  }

  @override
  Future<String?> requestProfilePictureView(
    int userId, {
    CancelToken? cancelToken,
  }) {
    return _postMessage(
      ApiEndpoints.profilePictureViewRequest,
      {'id': userId},
      cancelToken: cancelToken,
    );
  }

  @override
  Future<String?> requestGalleryView(int userId, {CancelToken? cancelToken}) {
    return _postMessage(
      ApiEndpoints.galleryImageViewRequest,
      {'id': userId},
      cancelToken: cancelToken,
    );
  }

  @override
  Future<String?> requestContactView(int userId, {CancelToken? cancelToken}) {
    return _postMessage(
      ApiEndpoints.viewContactStore,
      {'id': userId},
      cancelToken: cancelToken,
    );
  }

  List<MemberCardModel> _memberList(
    Response<Map<String, dynamic>> response,
  ) {
    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);

    return json
        .getList(['data'])
        .whereType<Map>()
        .map((item) => MemberCardModel.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  Future<String?> _postMessage(
    String path,
    Map<String, dynamic> body, {
    CancelToken? cancelToken,
  }) async {
    final response = await _client.post<Map<String, dynamic>>(
      path,
      data: body,
      cancelToken: cancelToken,
    );

    final data = response.data;
    final json =
        data == null
            ? <String, dynamic>{}
            : Map<String, dynamic>.from(data);
    _ensureSuccess(json, response.statusCode);
    return json.getNullableString(['message', 'msg']);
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
    if (!hasResultFlag) return;
    if (json.getBool(['result', 'success'], defaultValue: true)) return;

    throw ApiBusinessException(
      message: json.getNullableString(['message', 'error', 'msg']),
      statusCode: statusCode,
    );
  }

  /// Unwraps the `data` envelope; falls back to the root object.
  Map<String, dynamic> _data(Map<String, dynamic> json) {
    return json.getMap(['data', 'payload']) ?? json;
  }
}
