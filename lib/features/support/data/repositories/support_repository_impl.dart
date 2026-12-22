import 'package:dartz/dartz.dart';

import '../../../../core/errors/error_handler.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/support_entities.dart';
import '../../domain/repositories/support_repository.dart';
import '../datasources/support_remote_data_source.dart';

class SupportRepositoryImpl implements SupportRepository {
  SupportRepositoryImpl({
    required SupportRemoteDataSource remoteDataSource,
    required NetworkInfo networkInfo,
  }) : _remote = remoteDataSource,
       _networkInfo = networkInfo;

  final SupportRemoteDataSource _remote;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, List<SupportTicket>>> fetchTickets() {
    return _guard(() async {
      final models = await _remote.fetchTickets();
      return models.map((model) => model.toEntity()).toList();
    });
  }

  @override
  Future<Either<Failure, List<SupportCategory>>> fetchCategories() {
    return _guard(() async {
      final models = await _remote.fetchCategories();
      return models.map((model) => model.toEntity()).toList();
    });
  }

  @override
  Future<Either<Failure, String?>> createTicket({
    required String subject,
    required int categoryId,
    required String description,
  }) {
    return _guard(
      () => _remote.createTicket(
        subject: subject,
        categoryId: categoryId,
        description: description,
      ),
    );
  }

  @override
  Future<Either<Failure, String?>> replyToTicket({
    required int ticketId,
    required String reply,
  }) {
    return _guard(
      () => _remote.replyToTicket(ticketId: ticketId, reply: reply),
    );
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
