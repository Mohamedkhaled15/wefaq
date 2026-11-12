import 'package:dartz/dartz.dart';

import '../errors/failures.dart';

/// Result of every repository call: a typed [Failure] or the expected value.
typedef Result<T> = Future<Either<Failure, T>>;

/// Synchronous variant for cached reads.
typedef SyncResult<T> = Either<Failure, T>;

/// Base contract for every use case.
///
/// [Out] is the success type, [In] the (optional) parameter type.
abstract interface class UseCase<Out, In> {
  Result<Out> call(In params);
}

/// Use case that needs no parameters.
abstract interface class NoParamsUseCase<Out> {
  Result<Out> call();
}

/// Marker for use cases invoked without arguments.
class NoParams {
  const NoParams();
}
