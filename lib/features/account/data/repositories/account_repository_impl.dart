import 'package:dartz/dartz.dart';

import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/network/paginated_response.dart';
import '../../domain/entities/account_entities.dart';
import '../../domain/repositories/account_repository.dart';
import '../datasources/account_remote_data_source.dart';

class AccountRepositoryImpl implements AccountRepository {
  AccountRepositoryImpl({
    required AccountRemoteDataSource remoteDataSource,
    required NetworkInfo networkInfo,
  }) : _remote = remoteDataSource,
       _networkInfo = networkInfo;

  final AccountRemoteDataSource _remote;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, AccountDashboard>> fetchDashboard() {
    return _guard(() async {
      final model = await _remote.fetchDashboard();
      return model.toEntity();
    });
  }

  @override
  Future<Either<Failure, List<MembershipPackage>>> fetchPackages() {
    return _guard(() async {
      final models = await _remote.fetchPackages();
      return models.map((model) => model.toEntity()).toList();
    });
  }

  @override
  Future<Either<Failure, PaginatedResponse<PackageInvoice>>> fetchInvoices({
    required int page,
  }) {
    return _guard(() async {
      final response = await _remote.fetchInvoices(page: page);
      return PaginatedResponse<PackageInvoice>(
        items: response.items.map((model) => model.toEntity()).toList(),
        currentPage: response.currentPage,
        totalPages: response.totalPages,
        totalItems: response.totalItems,
        hasMore: response.hasMore,
      );
    });
  }

  @override
  Future<Either<Failure, List<PaymentOption>>> fetchPaymentTypes() {
    return _guard(() async {
      final models = await _remote.fetchPaymentTypes();
      return models.map((model) => model.toEntity()).toList();
    });
  }

  @override
  Future<Either<Failure, String?>> purchasePackage({
    required int packageId,
    required String amount,
    required String paymentMethod,
    int? manualPaymentId,
    String? transactionId,
    String? paymentDetails,
  }) {
    return _guard(
      () => _remote.purchasePackage(
        packageId: packageId,
        amount: amount,
        paymentMethod: paymentMethod,
        manualPaymentId: manualPaymentId,
        transactionId: transactionId,
        paymentDetails: paymentDetails,
      ),
    );
  }

  @override
  Future<Either<Failure, List<StaticPageContent>>> fetchStaticPages() {
    return _guard(() async {
      final models = await _remote.fetchStaticPages();
      return models.map((model) => model.toEntity()).toList();
    });
  }

  @override
  Future<Either<Failure, String?>> deactivateAccount() {
    return _guard(() => _remote.deactivateAccount());
  }

  @override
  Future<Either<Failure, String?>> deleteAccount() {
    return _guard(() => _remote.deleteAccount());
  }

  Future<Either<Failure, T>> _guard<T>(Future<T> Function() action) async {
    if (!await _networkInfo.isConnected) {
      return Left<Failure, T>(const NetworkFailure());
    }
    try {
      return Right<Failure, T>(await action());
    } catch (error) {
      return Left<Failure, T>(ErrorHandler.handle(error));
    }
  }
}
