import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/network/paginated_response.dart';
import '../../../../core/usecases/use_case.dart';
import '../entities/member_card.dart';
import '../repositories/discover_repository.dart';

class ShortlistsParams extends Equatable {
  const ShortlistsParams({this.page = 1});

  final int page;

  @override
  List<Object?> get props => [page];
}

class GetShortlistsUseCase
    implements UseCase<PaginatedResponse<MemberCard>, ShortlistsParams> {
  const GetShortlistsUseCase(this._repository);

  final DiscoverRepository _repository;

  @override
  Future<Either<Failure, PaginatedResponse<MemberCard>>> call(
    ShortlistsParams params,
  ) {
    return _repository.fetchShortlists(page: params.page);
  }
}
