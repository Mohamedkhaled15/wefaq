import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/network/paginated_response.dart';
import '../entities/account_entities.dart';

abstract interface class AccountRepository {
  /// `GET member/dashboard`
  Future<Either<Failure, AccountDashboard>> fetchDashboard();

  /// `GET packages`
  Future<Either<Failure, List<MembershipPackage>>> fetchPackages();

  /// `GET member/package-purchase-history?page=`
  Future<Either<Failure, PaginatedResponse<PackageInvoice>>> fetchInvoices({
    required int page,
  });

  /// `GET payment-types`
  Future<Either<Failure, List<PaymentOption>>> fetchPaymentTypes();

  /// `POST member/package-purchase`
  Future<Either<Failure, String?>> purchasePackage({
    required int packageId,
    required String amount,
    required String paymentMethod,
    int? manualPaymentId,
    String? transactionId,
    String? paymentDetails,
  });

  /// `GET static-page`
  Future<Either<Failure, List<StaticPageContent>>> fetchStaticPages();

  /// `POST member/account/deactivate`
  Future<Either<Failure, String?>> deactivateAccount();

  /// `POST member/account/delete`
  Future<Either<Failure, String?>> deleteAccount();
}
