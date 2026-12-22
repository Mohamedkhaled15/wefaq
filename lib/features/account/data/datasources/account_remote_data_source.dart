import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/paginated_response.dart';
import '../../../../core/utils/safe_json_ext.dart';
import '../models/account_models.dart';

abstract interface class AccountRemoteDataSource {
  Future<AccountDashboardModel> fetchDashboard({CancelToken? cancelToken});

  Future<List<MembershipPackageModel>> fetchPackages({
    CancelToken? cancelToken,
  });

  Future<PaginatedResponse<PackageInvoiceModel>> fetchInvoices({
    required int page,
    CancelToken? cancelToken,
  });

  Future<List<PaymentOptionModel>> fetchPaymentTypes({
    CancelToken? cancelToken,
  });

  Future<String?> purchasePackage({
    required int packageId,
    required String amount,
    required String paymentMethod,
    int? manualPaymentId,
    String? transactionId,
    String? paymentDetails,
    CancelToken? cancelToken,
  });

  Future<List<StaticPageContentModel>> fetchStaticPages({
    CancelToken? cancelToken,
  });

  Future<String?> deactivateAccount({CancelToken? cancelToken});

  Future<String?> deleteAccount({CancelToken? cancelToken});
}

class AccountRemoteDataSourceImpl implements AccountRemoteDataSource {
  AccountRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  @override
  Future<AccountDashboardModel> fetchDashboard({
    CancelToken? cancelToken,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.dashboard,
      cancelToken: cancelToken,
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);
    return AccountDashboardModel.fromJson(
      json.getMap(['data', 'payload']) ?? json,
    );
  }

  @override
  Future<List<MembershipPackageModel>> fetchPackages({
    CancelToken? cancelToken,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.packages,
      cancelToken: cancelToken,
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);

    return json
        .getList(['data'])
        .whereType<Map>()
        .map(
          (item) =>
              MembershipPackageModel.fromJson(Map<String, dynamic>.from(item)),
        )
        .toList();
  }

  @override
  Future<PaginatedResponse<PackageInvoiceModel>> fetchInvoices({
    required int page,
    CancelToken? cancelToken,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.packagePurchaseHistory,
      queryParameters: {'page': page},
      cancelToken: cancelToken,
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);

    return PaginatedResponse<PackageInvoiceModel>.fromJson(
      json,
      PackageInvoiceModel.fromJson,
    );
  }

  @override
  Future<List<PaymentOptionModel>> fetchPaymentTypes({
    CancelToken? cancelToken,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.paymentTypes,
      cancelToken: cancelToken,
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);

    return json
        .getList(['data'])
        .whereType<Map>()
        .map(
          (item) =>
              PaymentOptionModel.fromJson(Map<String, dynamic>.from(item)),
        )
        .toList();
  }

  @override
  Future<String?> purchasePackage({
    required int packageId,
    required String amount,
    required String paymentMethod,
    int? manualPaymentId,
    String? transactionId,
    String? paymentDetails,
    CancelToken? cancelToken,
  }) async {
    final fields = <String, dynamic>{
      'package_id': '$packageId',
      'amount': amount,
      'payment_method': paymentMethod,
      if (manualPaymentId != null) 'manual_payment_id': '$manualPaymentId',
      if (transactionId != null && transactionId.trim().isNotEmpty)
        'transaction_id': transactionId.trim(),
      if (paymentDetails != null && paymentDetails.trim().isNotEmpty)
        'payment_details': paymentDetails.trim(),
    };
    final response = await _client.post<Map<String, dynamic>>(
      ApiEndpoints.packagePurchase,
      data: FormData.fromMap(fields),
      cancelToken: cancelToken,
    );

    final json =
        response.data == null
            ? <String, dynamic>{}
            : Map<String, dynamic>.from(response.data!);
    _ensureSuccess(json, response.statusCode);
    return json.getNullableString(['message', 'msg']);
  }

  @override
  Future<List<StaticPageContentModel>> fetchStaticPages({
    CancelToken? cancelToken,
  }) async {
    final response = await _client.get<Map<String, dynamic>>(
      ApiEndpoints.staticPage,
      cancelToken: cancelToken,
    );

    final json = _payload(response.data, response.statusCode);
    _ensureSuccess(json, response.statusCode);

    return json
        .getList(['data'])
        .whereType<Map>()
        .map(
          (item) =>
              StaticPageContentModel.fromJson(Map<String, dynamic>.from(item)),
        )
        .toList();
  }

  @override
  Future<String?> deactivateAccount({CancelToken? cancelToken}) async {
    final response = await _client.post<Map<String, dynamic>>(
      ApiEndpoints.deactivateAccount,
      // Backend contract uses this exact field spelling.
      data: const {'deacticvation_status': 1},
      cancelToken: cancelToken,
    );

    final json =
        response.data == null
            ? <String, dynamic>{}
            : Map<String, dynamic>.from(response.data!);
    _ensureSuccess(json, response.statusCode);
    return json.getNullableString(['message', 'msg']);
  }

  @override
  Future<String?> deleteAccount({CancelToken? cancelToken}) async {
    final response = await _client.post<Map<String, dynamic>>(
      ApiEndpoints.deleteAccount,
      cancelToken: cancelToken,
    );

    final json =
        response.data == null
            ? <String, dynamic>{}
            : Map<String, dynamic>.from(response.data!);
    _ensureSuccess(json, response.statusCode);
    return json.getNullableString(['message', 'msg']);
  }

  Map<String, dynamic> _payload(Map<String, dynamic>? data, int? statusCode) {
    if (data == null) {
      throw ApiBusinessException(statusCode: statusCode);
    }
    return Map<String, dynamic>.from(data);
  }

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
}
