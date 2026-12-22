import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/account_entities.dart';
import '../../domain/repositories/account_repository.dart';

sealed class PackagesState extends Equatable {
  const PackagesState();

  @override
  List<Object?> get props => [];
}

class PackagesInitialState extends PackagesState {
  const PackagesInitialState();
}

class PackagesLoadingState extends PackagesState {
  const PackagesLoadingState();
}

class PackagesErrorState extends PackagesState {
  const PackagesErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class PackagesLoadedState extends PackagesState {
  const PackagesLoadedState(
    this.packages, {
    this.paymentOptions = const [],
    this.isSubmitting = false,
  });

  final List<MembershipPackage> packages;
  final List<PaymentOption> paymentOptions;
  final bool isSubmitting;

  PackagesLoadedState copyWith({
    List<MembershipPackage>? packages,
    List<PaymentOption>? paymentOptions,
    bool? isSubmitting,
  }) {
    return PackagesLoadedState(
      packages ?? this.packages,
      paymentOptions: paymentOptions ?? this.paymentOptions,
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }

  @override
  List<Object?> get props => [packages, paymentOptions, isSubmitting];
}

class PackagesCubit extends Cubit<PackagesState> {
  PackagesCubit({required AccountRepository repository})
    : _repository = repository,
      super(const PackagesInitialState());

  final AccountRepository _repository;

  Future<void> load() async {
    if (isClosed) return;
    emit(const PackagesLoadingState());

    final result = await _repository.fetchPackages();
    if (isClosed) return;

    result.fold(
      (failure) => emit(PackagesErrorState(failure.message)),
      (packages) => emit(PackagesLoadedState(packages)),
    );
  }

  Future<String?> refresh() async {
    if (isClosed) return null;
    final result = await _repository.fetchPackages();
    if (isClosed) return null;

    final latest = state;
    final existingOptions =
        latest is PackagesLoadedState
            ? latest.paymentOptions
            : const <PaymentOption>[];

    return result.fold((failure) => failure.message, (packages) {
      emit(PackagesLoadedState(packages, paymentOptions: existingOptions));
      return null;
    });
  }

  Future<({List<PaymentOption> options, String? error})>
  loadPaymentOptions() async {
    final latest = state;
    if (latest is PackagesLoadedState && latest.paymentOptions.isNotEmpty) {
      return (options: latest.paymentOptions, error: null);
    }

    final result = await _repository.fetchPaymentTypes();
    if (isClosed) return (options: const <PaymentOption>[], error: null);

    return result.fold(
      (failure) => (options: const <PaymentOption>[], error: failure.message),
      (options) {
        final current = state;
        if (current is PackagesLoadedState) {
          emit(current.copyWith(paymentOptions: options));
        }
        return (options: options, error: null);
      },
    );
  }

  Future<({String? message, String? error})> purchase({
    required MembershipPackage package,
    required PaymentOption option,
    String? transactionId,
    String? paymentDetails,
  }) async {
    if (isClosed) return (message: null, error: null);
    final current = state;
    if (current is PackagesLoadedState) {
      emit(current.copyWith(isSubmitting: true));
    }

    final result = await _repository.purchasePackage(
      packageId: package.id,
      amount: '${package.price}',
      paymentMethod: option.paymentTypeKey,
      manualPaymentId: option.manualPaymentId,
      transactionId: transactionId,
      paymentDetails: paymentDetails,
    );
    if (isClosed) return (message: null, error: null);

    final latest = state;
    if (latest is PackagesLoadedState) {
      emit(latest.copyWith(isSubmitting: false));
    }

    return result.fold(
      (failure) => (message: null, error: failure.message),
      (message) => (message: message, error: null),
    );
  }
}
