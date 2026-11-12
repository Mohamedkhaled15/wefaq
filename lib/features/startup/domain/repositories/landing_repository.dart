import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/landing_slide.dart';

abstract interface class LandingRepository {
  Future<Either<Failure, List<LandingSlide>>> fetchSlides();
}
